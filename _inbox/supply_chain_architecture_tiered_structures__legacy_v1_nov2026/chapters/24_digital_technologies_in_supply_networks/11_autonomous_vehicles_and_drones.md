## Autonomous Vehicles and Drones


### Learning Path

The material is ordered so that each step depends only on the ones before it:

1. **Vocabulary and the movement problem.** Autonomy only makes sense once the transport roles (first mile, middle mile, last mile) and the constraints on human-operated transport are clear.
2. **A concrete shipment.** Principles are easier to extract from one worked case.
3. **Taxonomy.** Ground and aerial vehicles are sorted by autonomy level, size, and role.
4. **Technology stack.** Sensing, decision-making, connectivity, and remote oversight.
5. **Operations and enterprise integration.** How a driverless vehicle or drone plugs into planning and execution systems.
6. **Sizing and economics.** The math behind safe stopping, fleet size, cost per mile, drone range, and delivery cost.
7. **Tiered-network implications.** How autonomy changes where nodes sit, how often goods move, and where risk concentrates.
8. **Regulation, safety, and risk.** These determine whether a design can operate legally and survive real conditions.

### Prerequisites

| Term | Definition |
| --- | --- |
| **Tiered supply network** | A structure in which materials flow through supplier tiers (Tier-3 → Tier-2 → Tier-1) to a manufacturer or brand owner, then through distribution nodes to customers. Transport links connect every node. |
| **First mile / middle mile / last mile** | First mile: pickup from a shipper to a hub. Middle mile (line-haul): long-distance movement between hubs or facilities. Last mile: final delivery to a customer or receiving dock. |
| **Transfer hub** | A facility where loads change carrier, vehicle, or driver. Autonomous line-haul commonly uses hubs near highways so that humans handle the complex local legs. |
| **TMS** | Transportation Management System: plans loads, tenders them to carriers, tracks shipments, and audits freight cost. |
| **WMS / YMS** | Warehouse Management System and Yard Management System: control inventory moves inside a building and trailer or container moves in the yard. |
| **ASN / EDI 856** | Advance Ship Notice: an electronic message listing what is on a shipment before it arrives. |
| **SSCC** | Serial Shipping Container Code, a GS1 identifier for a logistic unit such as a pallet. |
| **AMR / AGV** | Autonomous Mobile Robot (navigates dynamically) and Automated Guided Vehicle (follows fixed guidance). Both typically operate inside facilities. |
| **SAE J3016 levels** | A standard taxonomy of driving automation from Level 0 (none) to Level 5 (full). |
| **ODD** | Operational Design Domain: the specific conditions (roads, speeds, weather, lighting, geography) under which an automated system is designed to operate. |
| **DDT** | Dynamic Driving Task: the real-time perception, decision, and control needed to drive. |
| **UAS / UAV / drone** | Unmanned Aircraft System (the aircraft plus ground station and links), Unmanned Aerial Vehicle, and the common term. |
| **VLOS / BVLOS** | Visual Line of Sight / Beyond Visual Line of Sight: whether the operator can see the aircraft directly. |
| **DAA** | Detect and Avoid: the capability to sense other aircraft or obstacles and maneuver. |
| **C2 link** | Command-and-control data link between aircraft and operator. |
| **HOS** | Hours of Service: regulations limiting how long a human driver may drive. |
| **TCO** | Total Cost of Ownership. |

### Concrete Starting Point: One Shipment, Three Ways

**Example**

A Tier-1 supplier must deliver 24 pallets of components to an OEM distribution center 1,000 miles away, and also needs to get a single 1.5 kg replacement part to the OEM plant 9 km across town urgently. All time figures below are illustrative unless noted.

| Dimension | Conventional truck, solo driver | Driverless line-haul truck | Drone (urgent small part) |
| --- | --- | --- | --- |
| Movement constraint | US federal hours-of-service rules for property-carrying drivers cap driving at 11 hours in a 14-hour window, followed by 10 hours off duty (verify current rules) | Vehicle availability, ODD, refueling or charging, and inspection | Weather, battery, airspace permission |
| Driving time at an assumed 55 mph average | About 18.2 hours | Depends on speed, stops, and route | About 10 minutes flight at 54 km/h (assumed), plus handling |
| Elapsed time | About 29 hours (11 h drive, 10 h off duty, 7.2 h drive, plus a break) | One operator has stated about 15 hours for a 1,000-mile trip according to Aurora's own account of its driverless lane (company-reported) | Under 30 minutes door to door if cleared to fly |
| Human role | Driver is the sensor, decision-maker, and paperwork handler | Humans move to remote assistance, hub operations, and local legs | Remote supervisor, loader, and recipient |
| Typical limitation | Driver availability and legal clocks | Lane coverage and weather | Payload and range [TechCrunch](https://techcrunch.com/?p=3092457) |

**Principle extracted:** autonomy does not remove constraints. It substitutes one set for another. Human-driven transport is bound by labor and legal clocks. Autonomous transport is bound by ODD, sensor reliability, charging or fueling, regulatory permission, and remote-support capacity. A supply network benefits only where the new constraints are looser than the old ones for the flow in question.

### Core Principles

1. **Autonomy is conditional.** Every system works inside an ODD. Outside it, the system must stop safely, hand control to a human, or not operate.
2. **Substitute constraints.** Removing the driver relaxes HOS but introduces weather limits, sensor degradation, and software risk.
3. **Match mode to shipment.** Payload, distance, urgency, value density, and route structure decide which mode (truck, robot, drone) is sensible.
4. **Evidence before scale.** Operators build a safety case (a structured argument supported by simulation, closed-course testing, and field data) before removing observers.
5. **Infrastructure and data are part of the vehicle.** Maps, connectivity, charging, hubs, airspace services, and enterprise integrations decide real performance.
6. **Humans remain in the system.** Remote assistance, fleet operations, loading, inspection, and exception handling persist, though roles change.
7. **Regulation is local and moving.** Rules differ by jurisdiction and change quickly, so a network design must tolerate uneven permission.

### Taxonomy

#### Driving Automation Levels (SAE J3016)

| Level | Name | Who performs the driving task | Supply chain relevance |
| --- | --- | --- | --- |
| 0 | No automation | Human | Baseline |
| 1 | Driver assistance | Human, with one assist (e.g., adaptive cruise) | Common in fleets today |
| 2 | Partial automation | Human supervises continuously | Driver-assist packages |
| 3 | Conditional automation | System drives within ODD, human must take over on request | Limited in trucking [Inference] |
| 4 | High automation | System drives within ODD with no human fallback needed | Driverless trucks, delivery robots, yard tractors |
| 5 | Full automation | System drives everywhere | Not available [Inference] |

Commercial driverless freight is a Level 4 concept: automation within a bounded ODD.

#### Ground Autonomy Categories

| Category | Role | Notes |
| --- | --- | --- |
| Long-haul / line-haul autonomous trucks | Middle mile between hubs | Operators report driverless commercial hauls in Texas and the Sun Belt. See Emerging Developments. |
| Autonomous yard trucks | Moves trailers inside a facility yard | Private property, low speed, so a smaller ODD [Inference] |
| Platooning | A following truck uses short-gap, automated following behind a lead truck | Fuel savings are commonly cited but vary by gap, speed, and conditions [Unverified] |
| Off-highway autonomous haulage | Mining, quarry, port, construction | Controlled sites and fixed routes simplify the ODD [Inference] |
| Sidewalk and curb delivery robots | Last mile, small parcels, short distance | Low speed, small payload |
| Automated container terminal vehicles | Port horizontal transport | Typically fixed infrastructure and dedicated lanes |
| In-facility AMRs, AGVs, autonomous forklifts | Inside plants and warehouses | Treated as facility automation |

#### Aerial Categories

| Aircraft type | Strength | Limitation | Typical use |
| --- | --- | --- | --- |
| Multirotor | Hover, vertical takeoff and landing, simple | High power draw, short endurance | Short-range parcel delivery, inspection, inventory counting |
| Fixed-wing | Efficient cruise, longer range | Needs launch and recovery method | Longer-range delivery, mapping, medical supply routes |
| VTOL hybrid | Vertical takeoff plus efficient cruise | Added weight and complexity | Mid-range delivery |
| Helicopter-type | Heavier payload, fuel-based endurance | Cost, maintenance complexity | Heavy-lift trials [Unverified] |
| Tethered | Persistent power and position | Very limited mobility | Surveillance, fixed-point tasks |

**Delivery methods:** winch lowering, tether, parachute drop, landing and release, and drop into a receptacle. Each has different site requirements, noise, and safety implications.

#### Qualitative Mode Comparison

This is generalized guidance. Actual fit depends on route, vendor, and regulation. [Inference]

| Mode | Handling unit | Distance fit | Strengths | Main constraints |
| --- | --- | --- | --- | --- |
| Conventional truck | Pallet, trailer | Any | Flexible, universal | Driver availability, HOS clocks |
| Autonomous line-haul | Trailer, pallet | Long, highway-heavy | Near-continuous operation, consistent driving | ODD limits, lane coverage, remote support, regulation |
| Sidewalk robot | Parcel, grocery bag | Under a few km | Low cost per move at scale | Speed, weather, obstacles, small payload |
| Drone | Small parcel, urgent part | Short to medium | Speed, avoids traffic | Payload, weather, airspace, noise, battery |

### Technology Stack

#### The Sense-Plan-Act Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" role="img" aria-labelledby="t2">
<title id="t2">Autonomous Vehicle Stack (svg_diagram)</title>
<rect x="0" y="0" width="760" height="460" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#0f172a">Autonomous Vehicle Stack (svg_diagram)</text>
<rect x="18" y="55" width="108" height="70" rx="8" fill="#dbeafe" stroke="#334155" />
<text x="72" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Sensors</text>
<text x="72" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Camera, radar</text>
<rect x="141" y="55" width="108" height="70" rx="8" fill="#e0e7ff" stroke="#334155" />
<text x="195" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Perception</text>
<text x="195" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Objects, lanes</text>
<rect x="264" y="55" width="108" height="70" rx="8" fill="#ede9fe" stroke="#334155" />
<text x="318" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Localization</text>
<text x="318" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Map, GNSS, IMU</text>
<rect x="387" y="55" width="108" height="70" rx="8" fill="#fef3c7" stroke="#334155" />
<text x="441" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Prediction</text>
<text x="441" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Actor intent</text>
<rect x="510" y="55" width="108" height="70" rx="8" fill="#fde68a" stroke="#334155" />
<text x="564" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Planning</text>
<text x="564" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Route, motion</text>
<rect x="633" y="55" width="108" height="70" rx="8" fill="#dcfce7" stroke="#334155" />
<text x="687" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Control</text>
<text x="687" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Steer, brake</text>
<line x1="126" y1="90" x2="141" y2="90" stroke="#334155" stroke-width="2" marker-end="url(#arr2)" />
<line x1="249" y1="90" x2="264" y2="90" stroke="#334155" stroke-width="2" marker-end="url(#arr2)" />
<line x1="372" y1="90" x2="387" y2="90" stroke="#334155" stroke-width="2" marker-end="url(#arr2)" />
<line x1="495" y1="90" x2="510" y2="90" stroke="#334155" stroke-width="2" marker-end="url(#arr2)" />
<line x1="618" y1="90" x2="633" y2="90" stroke="#334155" stroke-width="2" marker-end="url(#arr2)" />
<rect x="18" y="150" width="723" height="50" rx="8" fill="#fee2e2" stroke="#334155" />
<text x="380" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Safety Monitor and Redundancy</text>
<text x="380" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Backup compute, braking, steering; minimal-risk maneuver on fault</text>
<rect x="18" y="215" width="723" height="50" rx="8" fill="#e5e7eb" stroke="#334155" />
<text x="380" y="237" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Connectivity</text>
<text x="380" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Cellular, satellite, or dedicated link for telemetry, updates, remote assistance</text>
<rect x="18" y="280" width="723" height="50" rx="8" fill="#cffafe" stroke="#334155" />
<text x="380" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Remote Assistance and Fleet Operations</text>
<text x="380" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Human oversight, exception handling, dispatch, monitoring</text>
<rect x="18" y="345" width="723" height="50" rx="8" fill="#fce7f3" stroke="#334155" />
<text x="380" y="367" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Enterprise Integration</text>
<text x="380" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">TMS, yard and dock scheduling, ASN and EDI, telemetry and proof of delivery</text>
<text x="380" y="428" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#475569">Top row: real-time driving loop. Lower layers: supporting systems around it.</text>
</svg>

The top row is the real-time loop that runs many times per second. The lower layers are the supporting systems that surround it.

#### Component Roles

| Component | Function | Notes |
| --- | --- | --- |
| Cameras | Classify objects, read lane markings and signals | Sensitive to glare, darkness, and weather |
| Radar | Measure range and relative speed | Robust in rain and fog, lower spatial resolution |
| LiDAR | 3D point cloud for shape and distance | Degrades in some precipitation and dust [Inference] |
| GNSS and IMU | Absolute position and motion | GNSS can degrade in tunnels and urban canyons |
| HD maps / mapping | Prior knowledge of lanes, geometry, infrastructure | Systems vary in how heavily they rely on maps |
| Perception | Detects and tracks objects | Typically machine-learned models |
| Prediction | Estimates what other road users will do | Source of many edge cases |
| Planning | Route, behavior, and trajectory decisions | Must respect traffic law and comfort |
| Control | Converts trajectory into steering, throttle, braking | Deterministic, safety-critical |
| Redundancy | Backup compute, power, braking, steering | Required for fail-operational behavior |
| Remote assistance | Human provides guidance when the system is uncertain | Architectures vary by vendor |

#### Drone-Specific Technology

| Component | Function |
| --- | --- |
| Flight controller and autopilot | Stabilization, navigation, failsafes |
| GNSS plus IMU, barometer | Position and altitude |
| Detect-and-Avoid sensors | Radar, cameras, ADS-B In, or acoustic sensing to find other aircraft |
| C2 link | Cellular, satellite, or radio link between aircraft and operator |
| Remote ID | Broadcast of aircraft identity and location. Required for most US drones under FAA rules (verify current applicability). |
| Winch, tether, or release | Payload delivery without landing |
| Parachute or ballistic recovery | Flight termination safety on failure |
| Docking stations / nests | Charging, battery swap, payload loading |
| Geofencing | Software boundary that blocks flight outside permitted areas |

**Airspace services:** UAS Traffic Management (UTM) concepts include UAS Service Suppliers (USS) that share flight plans and conflict information. In the US, LAANC (Low Altitude Authorization and Notification Capability) automates authorization in controlled airspace for eligible operations. Verify current availability for each use case.

#### Operational Design Domain Factors

| Factor | Ground vehicle | Drone |
| --- | --- | --- |
| Weather | Rain, snow, fog, wind | Wind, precipitation, icing, visibility |
| Lighting | Night, glare | Night flight rules, visual observer needs |
| Geography | Road type, speed, region | Airspace class, population density, terrain |
| Infrastructure | Lane markings, signage, map coverage | Landing sites, obstacles, communication coverage |
| Traffic | Density, construction | Other aircraft, birds |
| Temperature | Sensor and battery behavior | Battery capacity and performance drop in cold [Inference] |

**Key Points**

- Perception, prediction, planning, and control form a loop. Faults in any layer can cascade, so independent monitoring matters.
- Weather is a first-order ODD factor for both ground vehicles and drones. Aurora reported that weather limited its driverless operations in Texas roughly 40% of the time in the prior year (company-reported). [barchart](https://www.barchart.com/story/news/166586/aurora-triples-driverless-network-to-10-routes-and-prepares-to-expand-across-u-s-sun-belt)
- Remote assistance and enterprise integration are part of the system, not add-ons.

### Operations and Enterprise Integration

#### Where Autonomous Vehicles Fit in the Execution Flow

```mermaid
sequenceDiagram
    participant S as Shipper TMS
    participant C as Carrier platform
    participant H as Origin hub
    participant V as Autonomous truck
    participant R as Remote operations
    participant D as Destination hub
    S->>C: Tender load with ASN data
    C->>H: Schedule dock slot and trailer
    H->>V: Load released and seal recorded
    V->>R: Trip start telemetry
    V-->>R: Exception request (infrequent)
    R-->>V: Guidance or approval
    V->>D: Arrive and gate check-in
    D->>S: Proof of delivery and ASN receipt
```

Architectures vary by vendor: how much authority remote staff hold, and which party is the carrier of record, are contractual and design choices.

#### Integration Points

| Layer | Integration need |
| --- | --- |
| TMS | Tendering, routing eligibility (is the lane inside the provider's ODD?), rate quotes, tracking |
| Yard / dock | Gate check-in without a driver, trailer drop and pick, seal verification |
| WMS | Dock appointments, pallet-level data (SSCC), loading confirmation |
| EDI / API | ASN (856), status messages, proof of delivery |
| Telemetry | Position, ETA, and exceptions as shipment-visibility events |
| Insurance / claims | Responsibility allocation when no driver is present |

**Practical changes when the driver is removed:**

- Someone else must do the pre-trip inspection, cargo securement checks, and paperwork that a driver traditionally handled. Providers solve this with hub staff, sensors, or inspection tooling, and the split varies by operator [Inference].
- Roadside inspection and law-enforcement interaction procedures must be defined with regulators.
- Hubs need staffed handoff points near highways so that human drivers cover local first and last miles.

#### Hub-and-Lane Operating Model

Autonomous line-haul tends to run hub to hub on stable, long, highway-heavy lanes, with human-driven trucks covering first and last miles. This concentrates the ODD-friendly part of the journey and leaves complex urban driving to humans. [Inference, based on common provider descriptions]

### Algorithms and Logic

#### Mode Selection

```mermaid
flowchart TD
    A["Shipment: payload, distance, deadline, value"] --> B{"Payload under about 5 kg and distance under about 15 km?"}
    B -->|Yes| C{"Deadline under 1 hour and weather and airspace permit?"}
    C -->|Yes| C1["Drone delivery"]
    C -->|No| C2["Ground delivery or sidewalk robot"]
    B -->|No| D{"Lane long, stable, highway-heavy, inside an approved ODD?"}
    D -->|Yes| D1["Autonomous line-haul between transfer hubs"]
    D -->|No| D2["Conventional truck with driver-assist"]
```

The thresholds are placeholders for illustration. Real decisions depend on vendor capabilities and regulatory permission.

**Example**

```python
def select_mode(payload_kg, distance_km, deadline_h, weather_ok=True):
    """Illustrative rules only; thresholds are assumptions, not industry standards."""
    if payload_kg <= 2.5 and distance_km <= 12 and deadline_h <= 1:
        return "drone" if weather_ok else "ground (weather grounds drone)"
    if payload_kg >= 10000 and distance_km >= 800:
        return "autonomous line-haul truck (hub-to-hub)"
    return "conventional ground carrier"

cases = [
    (1.2, 8, 0.5, True),
    (1.2, 8, 0.5, False),
    (18000, 1600, 36, True),
    (400, 120, 24, True),
]
for c in cases:
    print(c, "->", select_mode(*c))
```

**Output**



```
(1.2, 8, 0.5, True) -> drone
(1.2, 8, 0.5, False) -> ground (weather grounds drone)
(18000, 1600, 36, True) -> autonomous line-haul truck (hub-to-hub)
(400, 120, 24, True) -> conventional ground carrier
```

Production logic would also consider cost, ODD coverage by date and time, remote-support capacity, regulatory status per jurisdiction, and shipment sensitivity.

#### Dispatch and Fleet Assignment

- **Task assignment:** match loads to vehicles considering location, battery or fuel, ODD eligibility, and maintenance state. Greedy nearest-vehicle rules are simple. Minimum-cost matching can improve on them.
- **Route eligibility:** a router should treat ODD coverage as a constraint, not a preference, and fall back to human-driven options for ineligible segments.
- **Weather re-planning:** forecast-driven decisions about whether to dispatch autonomously, delay, or reroute.
- **Remote-assist load balancing:** exceptions need staffed response. Queueing models apply (see Sizing).
- **Drone scheduling:** battery state, charging slots, payload swap time, airspace windows, and wind forecast determine feasible flights.

#### Path Planning Layers

- **Global route:** graph search (such as A*) over road or airway networks with cost $f(n) = g(n) + h(n)$.
- **Behavior and motion planning:** decide lane changes, yielding, and a feasible trajectory in real time.
- **Drone routing:** minimum-risk paths that avoid populated areas and obstacles, subject to airspace limits.

### Sizing and Economics

These are simplified models using illustrative inputs. Actual results vary with equipment, operations, and regulation.

#### Safe Stopping Distance and Sensor Range

$$d = v\, t_{r} + \frac{v^{2}}{2a}$$

where $v$ is speed (m/s), $t_r$ is total system latency (sensing, compute, actuation), and $a$ is achievable deceleration (m/s²).

**Example**

105 km/h is 29.17 m/s. Assume a loaded heavy truck can decelerate at 3.5 m/s² (assumption).

- With 0.5 s latency: $d = 29.17 \times 0.5 + 29.17^2 / (2 \times 3.5) = 14.6 + 121.5 = 136.1$ m.
- With 0.1 s latency: $d = 2.9 + 121.5 = 124.4$ m.

The braking term dominates, so perception must detect hazards well beyond 120 m. This is why long-range sensing matters for heavy trucks, and why lower speeds in poor conditions shrink the required range quickly (the braking term scales with $v^2$).

#### Hover Power and Drone Endurance

Momentum theory gives the ideal hover power for total rotor disk area $A$ and thrust $T = mg$:

$$P_{ideal} = \frac{T^{3/2}}{\sqrt{2\rho A}}, \qquad P_{elec} = \frac{P_{ideal}}{FM \cdot \eta}$$

where $\rho$ is air density (about 1.225 kg/m³ at sea level), $FM$ is the rotor figure of merit, and $\eta$ is motor and controller efficiency.

**Example**

Total mass 10 kg including payload, four rotors of 0.5 m diameter, $FM = 0.65$, $\eta = 0.85$ (assumptions).

- $A = 4 \times \pi \times 0.25^2 = 0.785$ m², $T = 98.1$ N.
- $P_{ideal} \approx 700$ W, so $P_{elec} \approx 1{,}268$ W.
- A 3 kg battery pack at 200 Wh/kg stores 600 Wh. With 80% usable, 480 Wh gives $480 / 1268 \approx 0.379$ h, or 22.7 minutes of hover.

**Cruise range:** if cruise power is 1,000 W (assumption) at 15 m/s (54 km/h), 480 Wh lasts 0.48 h, covering about 25.9 km total, or a round-trip radius of about 13 km. Real flights also include takeoff, landing, delivery hold time, wind, and temperature effects, so published ranges are best treated as vendor-specific.

#### Electric Range Upper Bound for Fixed-Wing Aircraft

$$R = \frac{e\, \eta\, f_b}{g} \cdot \frac{L}{D}$$

where $e$ is battery specific energy (J/kg), $\eta$ is overall efficiency, $f_b$ is battery mass fraction, $g = 9.81$ m/s², and $L/D$ is the lift-to-drag ratio.

**Example**

$e = 200$ Wh/kg $= 720{,}000$ J/kg, $\eta = 0.7$, $f_b = 0.30$, $L/D = 12$ (assumptions). Then $R \approx 185$ km. This ignores reserves, climb, and VTOL penalties, so it is a theoretical ceiling. It shows why efficient cruise (high $L/D$) extends range far beyond hover-dominated flight.

#### Autonomous Truck Fleet Sizing

$$N = \left\lceil \frac{D \cdot (t_{drive} + t_{dwell})}{24 \cdot A \cdot U} \right\rceil$$

- $D$ is one-way loads per day on the lane.
- $t_{drive}$ is one-way driving time in hours, and $t_{dwell}$ is time at each end for loading, inspection, and refueling or charging.
- $A$ is availability (maintenance, faults), and $U$ is target utilization.

**Example**

$D = 20$ loads/day, a 600-mile lane at 60 mph ($t_{drive} = 10$ h), $t_{dwell} = 1.5$ h, $A = 0.90$, $U = 0.85$.

- $N = \lceil 20 \times 11.5 / (24 \times 0.90 \times 0.85) \rceil = \lceil 12.53 \rceil = 13$ trucks.

**ODD sensitivity:** if driverless operation is possible only 85% of the time because of weather and other limits, fold that into availability: $A = 0.90 \times 0.85 = 0.765$, giving $N = \lceil 14.74 \rceil = 15$ trucks, or a fallback to human-driven capacity during excluded periods.

#### Cost per Mile and Breakeven Utilization

$$c_{mile} = \frac{F}{M} + v$$

where $F$ is annual fixed cost (equipment, insurance, technology), $M$ is annual miles, and $v$ is variable cost per mile.

**Example** (illustrative inputs, not market averages)

| Item | Conventional | Autonomous |
| --- | --- | --- |
| Fixed cost per year | $55,000 | $85,000 (adds autonomy hardware and safety systems) |
| Annual miles | 110,000 (HOS-limited) | 220,000 (assumed) |
| Driver wage per mile | $0.75 | $0 |
| Remote ops and software fee per mile | $0 | $0.25 |
| Fuel, maintenance, tires per mile | $0.70 | $0.70 |
| **Cost per mile** | **$1.95** | **$1.34** |

Breakeven annual miles for the autonomous truck:

$$M^{*} = \frac{F_a - F_c}{v_c - v_a} = \frac{30{,}000}{1.45 - 0.95} = 60{,}000 \text{ miles}$$

If the autonomous truck ran only 110,000 miles per year, its cost would be about $1.72 per mile, narrowing the gap from $0.61 to $0.23. In this example most of the advantage comes from utilization, not wage savings alone. Real cost structures differ by operator, and I cannot verify typical cost per mile for current commercial deployments.

#### In-Transit Inventory (Little's Law)

$$L = \lambda W$$

Average in-transit quantity ($L$) equals flow rate ($\lambda$) times average time in transit ($W$).

**Example**

480 pallets/day. Transit time falls from 2.0 days to 0.8 days.

- In-transit pallets: $480 \times 2.0 = 960$ falls to $480 \times 0.8 = 384$, a reduction of 576 pallets.
- At $8,000 per pallet and a 20\% annual carrying cost (assumptions): $576 \times 8000 \times 0.20 = \$921{,}600$ per year.

Faster, more consistent transit reduces pipeline inventory and safety stock. This benefit applies only if the faster lane is actually usable for the flow and variability declines.

#### Cost per Drone Delivery

$$c_{del} = \frac{C_{annual}}{n_{del}}$$

**Example** (illustrative)

Annual cost per drone: $25,000 purchase over 3 years ($8,333), batteries $2,000, maintenance $3,000, allocated operations (staff, nest, supervision) $14,000, for a total of about $27,333.

- 20 deliveries/day × 360 days = 7,200 per year gives about $3.80 per delivery.
- 8 deliveries/day = 2,880 per year gives about $9.49 per delivery.

Utilization dominates unit cost. Supervision ratio (drones per remote operator) also matters and is limited by regulatory approval.

#### Statistical Safety Evidence

If a system has run $n$ miles with zero failures, the "rule of three" gives an approximate 95% upper bound on the failure rate of $3/n$. To show a rate below $\lambda$, you need roughly $n \approx 3/\lambda$ failure-free miles.

**Example**

For a target of about 1.2 events per 100 million miles (an approximate US fatality-rate scale, [Unverified]; verify with national statistics): $n \approx 3 / (1.2 \times 10^{-8}) = 250$ million failure-free miles. This is why pure on-road mileage cannot prove safety quickly, and why safety cases combine simulation, closed-course testing, structured arguments, and field monitoring.

**Key Points**

- Utilization drives economics for both trucks and drones.
- ODD availability behaves like a reliability factor in capacity planning.
- Stopping distance scales with the square of speed, so perception range requirements rise rapidly.
- Statistical proof of safety by mileage alone is impractical, so layered evidence is used.

### Tiered Network Implications

#### Where Autonomy Sits Across the Network

```mermaid
flowchart LR
    T3["Tier-3 plant"] -->|"Truck, human driver"| T2["Tier-2 plant"]
    T2 --> T1["Tier-1 plant"]
    T1 -->|"First mile, human"| HUBA["Transfer hub A"]
    HUBA ==>|"Autonomous line-haul"| HUBB["Transfer hub B"]
    HUBB -->|"Last mile, human"| OEM["OEM plant or DC"]
    OEM --> DC["Regional DC"]
    DC -->|"Drone or ground robot"| CUST["Customer"]
    T1 -.->|"Urgent small parts by drone"| OEM
    VIS(["Shared visibility layer: ASN, telemetry, ETA"]) -.-> HUBA
    VIS -.-> HUBB
    VIS -.-> DC
```

#### Node and Lane Roles by Tier

| Network element | Typical autonomy focus | Reason |
| --- | --- | --- |
| Tier-3 / Tier-2 plants | In-plant AMRs, yard automation, drones for intra-campus urgent moves | Reduce internal handling, bridge buildings |
| Tier-1 supplier | Autonomous lanes to OEM, yard automation | Meet delivery windows and sequence requirements |
| OEM / brand DC | Yard trucks, driverless gate handling | Automate trailer moves, reduce dwell |
| Hub-to-hub lanes | Autonomous line-haul | Long, stable, highway-heavy segments |
| Regional DC to customer | Drone, sidewalk robot, human van | Small, urgent, or dense-area deliveries |
| Remote or hard-to-reach sites | Drone medical or spare-part supply | Replaces long or unreliable ground routes [Inference] |
| Mining, port, quarry | Off-highway autonomous haulage | Controlled sites favor autonomy [Inference] |

#### Effects on Network Design

- **Hours-of-service decoupling:** near-continuous operation shortens lane transit times and lets plants and DCs receive freight at times previously limited by driver clocks. Receiving docks may need extended hours.
- **Shipment size and frequency:** lower cost per mile and faster transit can make smaller, more frequent shipments economical, which reduces inventory but can raise dock and handling activity.
- **Hub placement:** transfer hubs near highways become strategic nodes, which shifts where cross-docks and drop yards are worth building.
- **Autonomy coverage ratio:** a useful planning metric is autonomy coverage ratio = autonomy-eligible lane-miles ÷ total lane-miles. Networks spanning jurisdictions with different rules will have uneven coverage.
- **Concentration risk:** one software version, one vendor, or one regulatory decision can affect many vehicles at once. A fleet-wide fault or a permission change is a correlated risk that human-driven fleets rarely have.
- **Visibility:** telematics and vehicle telemetry supply real-time position and ETA data that can feed multi-tier visibility platforms, when data-sharing agreements and interfaces exist.
- **Contracting and liability:** responsibility for cargo, inspection, and incidents shifts toward the technology provider and carrier of record, so contracts, insurance, and service-level agreements need revision.
- **Resilience:** autonomous lanes can add capacity where drivers are scarce, but they need a human-driven fallback when weather, regulation, or outages disable them.
- **Urgent inter-tier moves:** drones suit small, high-value, time-critical items (a part, a sample, a document) across short distances between tiers or buildings. They do not suit bulk flows.

**Key Points**

- Autonomy changes where nodes sit, how often goods move, and where risk concentrates.
- Hub-and-lane designs separate easy autonomous segments from complex human-handled ones.
- Plan for uneven permission and keep a fallback path for every autonomous lane.

### Regulation, Standards, and Safety

Regulation changes frequently and varies by jurisdiction. Confirm current status with the relevant authority before any decision.

#### Current Status (as of research for this reference)

**Drones (United States).** Commercial beyond-visual-line-of-sight flight has depended mainly on waivers and certificates. Routine BVLOS flight still requires a Part 107 waiver or a Part 135 certificate until a new rule is published and takes effect. The FAA's proposed Part 108 rule aims to change that. The proposed framework would replace the case-by-case waiver process with general FAA approval to fly BVLOS within an approved area. The FAA sent its final Part 108 rule to the White House's Office of Information and Regulatory Affairs on July 10, 2026. Neither the statutory deadline in the 2024 FAA reauthorization nor the executive-order deadline was met. As of late September 2026, the Federal Register docket still showed it as a proposed rule. The FAA has said it hopes to publish before the end of 2026, and publication would not necessarily mean immediate flying under the rule, because the final rule will set an effective date and may allow transition time. I cannot verify developments after the most recent sources I found, so check the Federal Register for the current status. [FAA Part 108 Delay: BVLOS Rule Stuck at OIRA (2026) +5](https://pickdrones.com/faa-part-108-bvlos-rule-delayed-oira-2026/)

**Ground autonomy (United States).** There is no unified federal framework for autonomous trucks, and states such as California and Texas have adopted divergent rules. Texas permits autonomous vehicle operation under state law. Federal motor-carrier rules written around a human driver (for example, procedures involving inspections and warning devices) have in some cases required waivers or exemptions for driverless trucks [Unverified: details vary by rule and time]. [breakbulk](https://breakbulk.news/autonomous-trucking-developers-accelerate-commercial-launches-as-200-driverless-rigs-set-for-2026-roads/)[freightwaves](https://www.freightwaves.com/?p=535209)

#### Standards and Frameworks

| Standard / framework | Scope |
| --- | --- |
| SAE J3016 | Driving automation levels and terminology |
| ISO 26262 | Functional safety of electrical and electronic systems in road vehicles |
| ISO 21448 (SOTIF) | Safety of the intended functionality: hazards from limitations in perception and decision logic |
| UL 4600 | Safety case approach for autonomous products |
| ISO/SAE 21434 | Cybersecurity engineering for road vehicles |
| UNECE R155 / R156 | Vehicle cybersecurity management and software-update management for type approval in participating regions |
| FAA Part 107 | Small UAS operating rules, primarily within visual line of sight |
| FAA Part 135 | Air carrier certification used for commercial drone delivery operations |
| FAA Part 108 (proposed) | Routine BVLOS operations, see status above |
| Remote ID rules | Broadcast of aircraft identification and location |
| ASTM F3411 / F3548 | Remote ID and UTM interoperability specifications (verify editions) |
| RTCA DO-365 | Detect-and-avoid performance standard for UAS (verify scope) |
| JARUS SORA and EASA categories | Risk-based operational approval for drones in Europe |
| IEC 62443 | Industrial automation and control system cybersecurity |

#### Safety Practices

- **Safety case:** a structured argument, with evidence, that the system is acceptably safe within its ODD.
- **Staged deployment:** supervised operation with observers, then driver-out, then scale, with metrics at each gate.
- **Minimal-risk maneuver:** the vehicle or aircraft reaches a safe state (pull over, land) on fault.
- **Cybersecurity:** segment vehicle and fleet networks, control remote access, manage secure software updates, keep audit logs.
- **Data governance:** privacy for camera and sensor data, retention rules, and incident reporting.
- **Community factors for drones:** noise, privacy, and local acceptance affect where and how often drones can operate.

### Implementation Lifecycle

1. **Use-case screening:** identify flows by volume, lane stability, distance, urgency, and value. Check ODD fit and regulatory permission.
2. **Provider model selection:** options include buying capacity from a carrier that operates autonomous trucks, licensing technology, or partnering with a drone delivery operator. Each shifts liability, cost structure, and control differently.
3. **Baseline measurement:** capture current transit times, variability, cost per mile, dwell, and damage rates.
4. **Pilot with defined metrics:** run on a limited lane or site, possibly with observers, and compare against the baseline.
5. **Integration build:** connect TMS, yard and dock systems, WMS, EDI or API messages, and telemetry feeds.
6. **Contract and insurance review:** define cargo liability, incident handling, service levels, data rights, and exit terms.
7. **Safety and compliance review:** confirm permits, certificates, inspection procedures, and incident response.
8. **Scale in phases:** add lanes or sites gradually, keep human-driven fallback capacity, and monitor KPIs.
9. **Continuous improvement:** review disengagement and exception logs, update ODD coverage, retune scheduling.

**Checkpoint 1:** Why must a router treat ODD coverage as a constraint rather than a preference?

**Answer:** A vehicle cannot legally or safely operate autonomously outside its ODD. Routing a load through an ineligible segment would force a human takeover, a stop, or a failed trip, so eligibility must be a hard constraint with a fallback path.

### Performance Indicators

| KPI | Meaning |
| --- | --- |
| Cost per mile / per delivery | Total operating cost normalized by distance or delivery |
| Transit time and variability | Mean and spread of lane or delivery time |
| ODD availability | Share of time autonomous operation is permitted and possible |
| Fleet utilization | Productive hours or miles versus available |
| Interventions or disengagements per distance | Frequency of human involvement |
| Remote-assist response time and ratio | Speed and staffing of exception handling |
| Safety events per distance | Incidents, near-misses, rule violations |
| On-time delivery rate | Share of loads or deliveries meeting their window |
| Dock dwell time | Time at hubs and facilities |
| Battery and charging efficiency | Energy use and charging downtime |
| Autonomy coverage ratio | Share of network lane-miles eligible for autonomy |
| Perfect order rate | Orders on time, complete, undamaged, with correct documents |

### Risks and Failure Modes

| Risk | Description | Mitigation |
| --- | --- | --- |
| ODD exceedance | Weather or conditions fall outside design limits | Forecast-based dispatch, conservative ODD limits, human-driven fallback |
| Perception failure | Unusual objects or conditions confuse sensors | Sensor diversity, redundancy, testing on edge cases |
| Software defect or update | A release causes unexpected behavior fleet-wide | Staged rollout, monitoring, rollback plans |
| Cybersecurity | Compromise of vehicles, links, or fleet platforms | Segmentation, authentication, secure updates, IEC 62443 and ISO/SAE 21434 practices |
| Connectivity loss | Link outage disrupts remote assistance or telemetry | Onboard fallback behavior, multiple links |
| Regulatory change | Permissions, certificates, or rules shift | Contract flexibility, monitoring of rule changes |
| Concentration risk | One vendor, one lane, or one version affects many shipments | Multi-sourcing, mixed fleets, diversified lanes |
| Cargo integrity | No driver to notice shifted loads or damage | Seal verification, inspection at hubs, onboard sensing |
| Liability ambiguity | Unclear responsibility after an incident | Explicit contracts and insurance |
| Public acceptance and noise | Community objections limit operations | Engagement, route selection, noise management |
| Drone-specific hazards | Collision, payload drop, battery fire | Parachutes, geofencing, battery management, flight-termination systems |
| Workforce transition | Driver and dispatcher roles change | Retraining, redeployment to hub and remote-operations roles |

**Checkpoint 2:** A drone's annual allocated cost is about $27,333. How does cost per delivery change if it flies 8 deliveries per day instead of 20 over 360 days?

**Answer:** At 20 per day (7,200 per year) the cost is about $3.80. At 8 per day (2,880 per year) it is about $9.49. Utilization drives unit cost because most costs are fixed per aircraft.

### Emerging Developments

- **Driverless trucking at commercial scale:** In May 2026 Aurora and McLane announced a move from a supervised pilot to fully driverless commercial hauls in Texas, and Aurora targets more than 200 driverless trucks in operation by the end of 2026. As of January 2026 Aurora reported 250,000 driverless miles and no collisions attributed to its driver system. Some of its operations on Paccar trucks carry a human safety observer at the manufacturer's request. These figures are company-reported, and I cannot verify whether the end-of-2026 fleet target has been met. [Aurora Innovation Launches Driverless Trucking with McLane on Dallas-Houston Corridor +2](https://www.kucoin.com/news/flash/aurora-innovation-launches-driverless-trucking-with-mclane-on-dallas-houston-corridor)
- **Drone delivery scaling:** Walmart reported more than 1 million drone deliveries by the end of May 2026, with an average delivery time of about 23 minutes. Walmart and Wing plan to add 150 stores, reaching 270 drone delivery locations by the end of 2027. In November 2026 Walmart and Zipline announced an agreement to add 300 drone delivery sites. These are announced plans and company-reported results rather than independently verified performance. [Walmart plans to bring delivery drones to Philly in 2027 +2](https://www.phillyvoice.com/walmart-drones-delivery-philly/)
- **BVLOS rulemaking:** the outcome of the US Part 108 process will shape how fast drone logistics can scale beyond waiver-based operations.
- **Learned driving and flight models:** [Speculation] End-to-end learned models may reduce hand-engineered logic, but their safety assurance at scale remains an open question.
- **Electrification synergy:** [Inference] Autonomous electric trucks and drones both depend on charging and battery logistics, so hub design may increasingly combine charging, inspection, and transfer.
- **Heavy-lift and middle-mile cargo drones:** [Unverified] Pilot programs exist, and commercial maturity varies by vendor and jurisdiction.
- **Other regions:** [Unverified] Autonomous freight and delivery programs are active in several countries, and regulatory treatment differs widely.

**Checkpoint 3:** A network spans three states, and only two permit driverless trucks. How should the planner treat the third state's lanes?

**Answer:** Mark them as ineligible for autonomy in the routing model and plan a human-driven or hub-handoff path for those segments. The autonomy coverage ratio for the network falls accordingly, which affects the expected savings.

**Conclusion**

Autonomous vehicles and drones substitute one set of constraints for another: driver clocks and labor availability give way to ODD limits, weather, battery or fuel, regulation, and remote-support capacity. Value comes from matching mode to flow, driving utilization, integrating the vehicle with TMS, yard, and dock systems, and keeping fallback capacity. In a tiered network, autonomy shifts hub placement, shipment frequency, and risk concentration, and it generates telemetry that can feed cross-tier visibility. Because regulation is jurisdictional and still moving, a robust design plans for uneven permission and verifies current rules before committing.

**Related Topics**

- Autonomous Mobile Robots and Facility Automation
- Transportation Management Systems and Carrier Integration
- Yard Management and Dock Scheduling
- Middle-Mile Network Design and Transfer Hubs
- Last-Mile Delivery Models and Micro-Fulfillment
- Unmanned Traffic Management and Airspace Integration
- Functional Safety and Safety Case Methodology
- Telematics, IoT, and Shipment Visibility
- Electrification and Charging Infrastructure for Fleets
- Supply Chain Risk, Resilience, and Concentration Risk
- Insurance and Liability for Autonomous Operations
- Cybersecurity for Connected and Autonomous Fleets