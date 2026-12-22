## ISO 3691 Part 4 Driverless Industrial Trucks

ISO 3691-4 is the international safety standard for driverless industrial trucks and their systems. In practice that covers automated guided vehicles (AGVs), autonomous mobile robots (AMRs) that move loads, automated tuggers, under-ride carts and similar platforms used in factories and warehouses. It is a Type-C (product-specific) machinery safety standard. It adapts generic machinery risk-assessment and functional-safety methods to mobile machines that move autonomously among people, racks, conveyors and other vehicles.

For robotics and automation engineers, ISO 3691-4 is the main reference that turns navigation and fleet-control software into a safe machine. It defines what the safety layer must guarantee even when perception, planning and fleet management behave unexpectedly.

**Key Points**

- The standard covers the truck and its "system": the control system (on the truck or off it), guidance means and the power system interface.
- Personnel detection, controlled stopping, speed limiting, emergency stop and safe operating modes form the safety core.
- The operating environment is part of the safety concept. The user must prepare the operating zone, and the manufacturer must tell them how.
- Safety-related control functions need a demonstrated Performance Level (PL) under ISO 13849-1, typically PL d with a Category 3 architecture for the most critical functions.
- Verification is by inspection, measurement and functional test, including braking and detection tests on the real truck.

### Standard Status and Edition History

| Document | Status (from sources retrieved) |
| --- | --- |
| ISO 3691-4:2020 (Edition 1) | Withdrawn after publication in February 2020. |
| ISO 3691-4:2023 (Edition 2) | Published as Edition 2 in 2023. It is listed as a standard to be revised. |
| ISO/DIS 3691-4 (Edition 3) | A Draft International Standard in the enquiry phase with ISO members, which will replace the 2023 edition. |
| prEN ISO 3691-4 (CEN) | A European draft of the same text, with a close of voting in September 2026. [Reference number +4](https://www.iso.org/standard/70660.html?browse=tc) |

- The draft revision names the truck types per the industrial-truck vocabulary standard ISO 50531:2020. The examples given include automated guided vehicles, autonomous mobile robots, bots, automated guided carts, tunnel tuggers and under carts. [iso](https://www.iso.org/standard/88615.html?browse=tc)
- Draft text can change before publication. This document describes the published 2023 edition as the baseline and flags points taken from the draft separately. Check the ISO catalogue and the applicable regional adoption (for example the EN ISO version) for the current edition before using it on a project.

### Scope

#### Covered

- The standard specifies safety requirements and means of verification for driverless industrial trucks and their systems. [iso](https://www.iso.org/standard/83545.html?browse=ics)
- In the draft, a driverless truck is a powered truck designed to operate automatically. The system comprises the control system (which may be on the truck, separate from it, or both), the guidance means and the power system. Requirements for power sources themselves are not covered. [evs](https://www.evs.ee/en/pren-iso-3691-4)
- The draft also covers trucks with automatic modes that need operator action to start or enable them, trucks that can carry riders (who are not treated as drivers or operators), trucks with additional manual modes, and trucks with a maintenance mode for manual operation of truck functions. [evs](https://www.evs.ee/en/pren-iso-3691-4)
- The condition of the operating zone strongly affects safe operation, and the draft specifies preparation of the operating zone in an annex. [evs](https://www.evs.ee/en/pren-iso-3691-4)

#### Not Covered or Limited

- A draft description of the revision states the document applies where people in the area have specific training, instruction or awareness. It does not cover trucks solely guided mechanically, or trucks controlled only by a remote operator. [din](https://www.din.de/en/wdc-proj:din21:375826124)
- Exclusions include trucks intended for public zones (see ISO 13482 for personal care robots), operation on public roads, operation in potentially explosive atmospheres and military applications. [iso](https://www.iso.org/contents/data/standard/08/35/83545.html)
- The draft does not treat noise, vibration and ionizing or non-ionizing radiation as significant hazards within its scope, and it excludes operation with specific hygienic requirements. [iso](https://www.iso.org/standard/88615.html?browse=tc)
- The draft contains no safety requirements for trailers towed behind a truck or for elevated-operator trucks. [evs](https://www.evs.ee/en/pren-iso-3691-4)
- Trucks manufactured before the publication date of the standard are outside its application.

#### Boundary Cases

| Product | Likely framework |
| --- | --- |
| AGV or AMR carrying pallets in a factory | ISO 3691-4 |
| AMR operating among untrained public (retail, airport) | Public-zone requirements, for example ISO 13482 where applicable; ISO 3691-4 is not intended for these zones |
| Mobile manipulator (robot arm on a mobile base) | ISO 3691-4 for the truck function plus ISO 10218 and related requirements for the manipulator; the combination needs a joint risk assessment [Inference] |
| Pedestrian-propelled or manually driven trucks | Other parts of the ISO 3691 series |
| Truck in an explosive atmosphere | Outside ISO 3691-4; explosion-protection rules apply |

### Normative and Regulatory Context

ISO 3691-4 sits in the standard three-tier hierarchy of machinery safety standards. Type A standards give basic principles, Type B standards cover safety aspects or safeguards, and Type C standards cover one machine family.

```mermaid
flowchart TD
    A["Type A: ISO 12100<br/>Risk assessment and risk reduction"] --> B1["Type B: ISO 13849-1 / -2, IEC 62061<br/>Safety-related control systems"]
    A --> B2["Type B: IEC 60204-1, ISO 13850<br/>Electrical equipment, emergency stop"]
    A --> B3["Type B: IEC 61496-1/-3, ISO 13855<br/>Protective sensing devices, safeguard positioning"]
    B1 --> C["Type C: ISO 3691-4<br/>Driverless industrial trucks"]
    B2 --> C
    B3 --> C
    D["ISO 22915 series<br/>Stability verification"] --> C
    E["ISO 20898<br/>Electrical requirements for industrial trucks"] --> C
    C --> F["Manufacturer: design, verification,<br/>information for use"]
    C --> G["User and integrator: operating zone,<br/>procedures, training"]
```

| Standard | Relevance (brief refresher) |
| --- | --- |
| ISO 12100 | Defines the iterative risk assessment and the three-step risk reduction method: inherently safe design, safeguarding, information for use |
| ISO 13849-1 / -2 | Define Performance Levels (PL a–e) for safety-related control parts and their validation |
| IEC 62061 | Alternative functional safety method using SIL for machinery |
| IEC 60204-1, ISO 13850 | Electrical equipment of machines, stop categories and emergency stop function |
| IEC 61496-1 / -3 | Electro-sensitive protective equipment, including laser scanners (AOPDDR) widely used for personnel detection |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of the human body |
| ISO 22915 series | Verification of stability of industrial trucks |
| ISO 20898 | Electrical requirements for industrial trucks |
| ISO 3691-1 and other parts | Safety requirements for other families of industrial trucks |
| ISO 13482 | Personal care robots, relevant for public-zone mobile robots |
| ISO 10218 | Industrial robots, relevant for the arm of a mobile manipulator |

**Regulatory notes** [Unverified: confirm current citations and dates]

- In the European Union, machinery falls under the Machinery Directive 2006/42/EC, which the Machinery Regulation (EU) 2023/1230 replaces from January 2027. Conformity with a harmonized standard gives presumption of conformity only when the standard's reference is published in the Official Journal. Check the listing for the current EN ISO 3691-4 edition.
- In North America, AGV and mobile robot safety is addressed by standards such as ANSI/ITSDF B56.5 and ANSI/RIA R15.08, alongside workplace rules. Check which editions are in force and accepted by the customer or authority.
- The legal duty to ensure safety rests with the manufacturer, integrator and employer. A standard is evidence of how to meet it, not a replacement for the legal requirement.

### Risk Assessment Approach

The manufacturer performs a risk assessment per ISO 12100 across all life phases (commissioning, automatic operation, manual operation, maintenance, charging, transport, decommissioning). The draft states that the document applies to all significant hazards, hazardous situations and hazardous events over the truck's life, as listed in an annex, for intended use and reasonably foreseeable misuse. [iso](https://www.iso.org/standard/88615.html?browse=tc)

#### Typical Hazard Groups for Driverless Trucks

| Hazard | Example situation | Typical protective measure |
| --- | --- | --- |
| Collision with persons | Pedestrian steps into the truck's path at an aisle crossing | Personnel detection with sufficient protective field, speed limits, warning signals |
| Crushing and shearing | Person between load or truck and a rack, wall or other vehicle | Clearances in the operating zone, side detection, speed limits near fixed structures |
| Load falling or shifting | Unstable pallet during braking or turning | Acceleration and deceleration limits, load securing, load detection |
| Tip-over or runaway | Ramp travel, high CoG load, brake failure | Stability verification, parking brake, speed limits on slopes |
| Unexpected movement | Start during maintenance or after power restoration | Mode selection, energy isolation, defined restart behavior |
| Loss of guidance or localization | Map mismatch, sensor blinding, wheel slip | Safety-rated monitoring, stop on guidance loss |
| Loss of communication | Wireless dropout, controller failure | Safe stop on safety-related communication loss |
| Interface hazards | Lifts, doors, conveyors, charging stations, handover points | Interlocked handshakes, safe interface design |
| Electrical and battery | Short circuit, overheating, fire during charging | Protection devices, thermal monitoring, charging safeguards |
| Manual and maintenance modes | Person near moving parts during diagnostics | Restricted speed, hold-to-run enabling device, lockout |

**Example**

A hazard register entry for an AMR carrying 1,000 kg pallets:

```yaml
- id: HZ-012
  hazard: "Collision with pedestrian emerging from behind a rack at aisle intersection"
  phase: automatic_operation
  exposed_persons: ["trained operator", "maintenance technician"]
  initial_risk: high            # project-defined scale
  measures:
    - type: inherent_design
      detail: "Rounded bumper edges; payload height limit to preserve scanner view"
    - type: safeguarding
      detail: "Safety laser scanner PL d / Cat 3 with speed-dependent protective fields"
    - type: safeguarding
      detail: "Speed limit 0.8 m/s in intersection zones (zone map, safety-monitored)"
    - type: information
      detail: "Floor markings, warning lights, operator training, traffic rules"
  residual_risk: acceptable
  verification: ["VT-03 braking and detection test", "VT-07 intersection speed test"]
```

### Safety Requirements and Protective Measures

The summary below groups the main requirement areas. Clause numbers and numeric limits should be taken from the licensed text of the applicable edition.

| Function or area | Typical implementation | Typical expectation |
| --- | --- | --- |
| Personnel detection | Safety laser scanner (IEC 61496-3), bumpers, or other detection means, covering the direction of travel | Safety-rated; usually PL d, Category 3 [Unverified] |
| Controlled stopping | Service brake or drive-based braking plus a holding brake | Stop within the detected zone at specified speeds and loads |
| Speed limitation | Safety-monitored maximum speed, possibly by zone | Safety-rated monitoring consistent with the stopping model |
| Emergency stop | Manual devices on the truck, optional wireless or remote devices | Stop category 0 or 1 per IEC 60204-1; reset must not cause restart |
| Warning devices | Visual and acoustic signals, direction indicators | Signals before and during movement as risk requires |
| Operating modes | Automatic, manual, maintenance, with secure mode selection | Restricted manual speed, enabling device, defined restart behavior |
| Load handling | Lift, conveyor, fork or tow devices with interlocks | Prevent unintended movement, safe behavior on power loss |
| Stability | Tilt and stability design, speed and acceleration limits | Verified by calculation and test (see the ISO 22915 series) [Inference] |
| Communication | Safety-related wireless or fieldbus links | Fault leads to safe state; safety fieldbus profiles where used |
| Charging and power | Charging contacts, battery management | Safe interfaces; power source requirements themselves are limited in scope |

#### Personnel Detection

- The detection means must cover the truck's path of travel, including the turning envelope and any load overhang.
- Protective fields have to be long enough for the truck to stop before reaching a detected person (see the quantitative section below).
- Performance is verified with specified test pieces placed in the field. The dimensions and placements are defined in the standard. [Unverified: confirm test-piece dimensions and positions in the licensed text; a vertical cylinder of roughly 200 mm diameter is often cited.]
- Plan for blind zones, such as behind racks, low obstacles and areas outside the sensor's height range.
- Reverse motion and side movement need equivalent consideration when the truck can move that way.
- Dynamic field switching (changing field size with speed, steering angle or load) must itself be safety-rated, because a wrong field selection is a dangerous failure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img">
<title>Protective and Warning Fields on a Driverless Truck (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Protective and Warning Fields on a Driverless Truck (svg_diagram)</text>
<polygon points="320,120 610,60 610,300 320,240" fill="#f2c94c" fill-opacity="0.20" stroke="#c9a227" stroke-width="2" />
<polygon points="320,135 500,105 500,255 320,225" fill="#eb5757" fill-opacity="0.28" stroke="#c0392b" stroke-width="2" />
<rect x="170" y="150" width="150" height="70" rx="6" fill="#4f6bed" fill-opacity="0.35" stroke="#2b3f9e" stroke-width="2" />
<rect x="185" y="156" width="120" height="58" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 3" />
<text x="245" y="190" text-anchor="middle" font-size="12" fill="currentColor">Truck + load</text>
<line x1="180" y1="132" x2="300" y2="132" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="240" y="124" text-anchor="middle" font-size="12" fill="currentColor">Direction of travel</text>
<text x="410" y="185" text-anchor="middle" font-size="13" fill="currentColor">Protective field: stop</text>
<text x="548" y="105" text-anchor="middle" font-size="12" fill="currentColor">Warning / slow-down field</text>
<circle cx="548" cy="180" r="9" fill="currentColor" fill-opacity="0.6" />
<text x="548" y="206" text-anchor="middle" font-size="12" fill="currentColor">Person</text>
<text x="320" y="335" text-anchor="middle" font-size="12" fill="currentColor">Field length = reaction distance + braking distance + tolerances</text>
<text x="320" y="353" text-anchor="middle" font-size="12" fill="currentColor">Fields switch with speed, steering angle and load size (illustrative)</text>
</svg>

#### Braking and Stopping

- The truck needs a service braking capability that stops it reliably under all permitted conditions of load, slope and floor condition.
- A holding or parking brake must hold the truck on the maximum permitted slope with maximum load, including after power loss. [Inference: typical design practice; confirm the exact requirement in the standard.]
- Stopping performance must be verified with the heaviest and the lightest permitted loads, because deceleration depends on mass.
- Brake wear, floor friction and contamination change stopping performance over time, so inspection intervals need defining.

#### Emergency Stop and Protective Stops

- **Emergency stop** is a manually triggered function with priority over other functions. IEC 60204-1 defines stop categories 0 (immediate power removal), 1 (controlled stop, then power removal) and 2 (controlled stop with power maintained).
- **Protective stop** is an automatic stop triggered by a safety function, such as personnel detection. Automatic restart after the cause clears may be acceptable under defined conditions set by the risk assessment [Unverified: confirm conditions in the standard]. Restart after an emergency stop needs a deliberate manual reset.
- Wireless emergency stop devices need loss-of-link behavior that leads to a stop.

#### Operating Modes

| Mode | Typical safety considerations |
| --- | --- |
| Automatic | Full safety functions active; personnel detection, speed monitoring |
| Manual | Restricted speed, hold-to-run enabling device, operator in a safe position, safeguards remain active as risk requires |
| Maintenance | Restricted functions, secure mode selection (key or equivalent), energy isolation for hazardous work |
| Rider mode (if provided) | Rider restraint or position requirements, speed limits, rider is not an operator or driver |

#### Load Handling

- Interlocks should prevent unintended movement of lifting, conveying or tilting devices while the truck travels or while persons are exposed.
- Load presence and position detection reduce the risk of driving with an unsecured or misplaced load.
- On power loss, load handling devices should not drop or move the load uncontrolled.

### Operating Zone Preparation

The user and integrator must prepare the environment, and the manufacturer must provide the requirements in the information for use. Typical elements:

- Clearances between the truck or load and fixed structures, and passages for people where required. A minimum lateral clearance of 0.5 m is a commonly cited value [Unverified: confirm numeric values for the applicable edition].
- Floor condition: flatness, gradients, friction, cleanliness, and absence of gaps that could affect traction or stability.
- Traffic rules and zoning: pedestrian crossings, areas where the truck operates alone, mixed-traffic aisles and speed-limit zones.
- Floor markings and signs that make the truck's path and restricted areas visible to people.
- Guarding or access control for areas where persons must not be present.
- Interfaces: lifts, doors, conveyors and charging stations with safe handshake protocols.
- Wireless coverage and electromagnetic conditions adequate for safety-related communication.
- Lighting and visibility sufficient for sensors and for people to see the truck.

### Quantitative Design: Protective Field and Stopping

The stopping distance combines the distance traveled during the response time with the braking distance:

$$s_{stop} = v \cdot t_r + \frac{v^2}{2a}$$

where $v$ is the truck speed, $t_r$ is the total response time (sensor, logic and brake reaction) and $a$ is the achievable deceleration. Deceleration depends on braking force and total mass, and is limited by tire-floor friction:

$$a = \min\left(\frac{F_{brake}}{m_{truck} + m_{load}},\ \mu g\right)$$

The required protective field length adds the sensor tolerance and a margin:

$$L_{field} = v \cdot t_r + \frac{v^2}{2a} + Z_{sensor} + d_{margin}$$

For a given available field length $L$, the maximum permitted speed is the positive root of the same relationship:

$$v_{max} = -a\,t_r + \sqrt{a^2 t_r^2 + 2a\,(L - Z_{sensor} - d_{margin})}$$

The truck's own speed ceiling then caps that value. These are engineering models. The standard sets verification requirements, and real performance has to be measured on the truck with representative floors and loads.

**Example**

```python
import math
from dataclasses import dataclass

G = 9.81


@dataclass(frozen=True)
class AgvParams:
    mass_truck_kg: float = 600.0
    brake_force_n: float = 1200.0
    mu_floor: float = 0.4
    t_sensor_s: float = 0.080
    t_logic_s: float = 0.040
    t_brake_s: float = 0.230     # brake/drive-chain reaction time
    scanner_tol_m: float = 0.10
    margin_m: float = 0.15
    v_max_ms: float = 1.5

    @property
    def t_response_s(self) -> float:
        return self.t_sensor_s + self.t_logic_s + self.t_brake_s


def decel(p: AgvParams, load_kg: float) -> float:
    """Achievable deceleration, limited by braking force and floor friction."""
    return min(p.brake_force_n / (p.mass_truck_kg + load_kg), p.mu_floor * G)


def field_length(p: AgvParams, v: float, load_kg: float) -> float:
    """Protective field length needed at speed v (m/s) for a given payload."""
    a = decel(p, load_kg)
    return v * p.t_response_s + v * v / (2.0 * a) + p.scanner_tol_m + p.margin_m


def max_speed(p: AgvParams, field_m: float, load_kg: float) -> float:
    """Highest speed whose required field fits in field_m, capped at v_max."""
    a = decel(p, load_kg)
    t = p.t_response_s
    usable = field_m - (p.scanner_tol_m + p.margin_m)
    if usable <= 0.0:
        return 0.0
    v = -a * t + math.sqrt(a * a * t * t + 2.0 * a * usable)
    return min(v, p.v_max_ms)


if __name__ == "__main__":
    p = AgvParams()
    print(f"{'speed':>9}{'empty':>9}{'loaded':>9}")
    for v in (0.4, 0.8, 1.2, 1.6):
        fe = field_length(p, v, 0.0)
        fl = field_length(p, v, 1000.0)
        print(f"{v:>5.1f} m/s{fe:>7.2f} m{fl:>7.2f} m")
    L = 2.0
    print(f"max speed for {L:.1f} m field: "
          f"empty {max_speed(p, L, 0.0):.2f} m/s, "
          f"loaded {max_speed(p, L, 1000.0):.2f} m/s")
```

**Output**

```text
    speed    empty   loaded
  0.4 m/s   0.43 m   0.50 m
  0.8 m/s   0.69 m   0.96 m
  1.2 m/s   1.03 m   1.63 m
  1.6 m/s   1.45 m   2.52 m
max speed for 2.0 m field: empty 1.50 m/s, loaded 1.38 m/s
```

**Key Points**

- A loaded truck needs a much longer field than an empty one at the same speed, so a single static field sized for the empty case is unsafe.
- Load-dependent field and speed selection must be safety-rated. If the safety function cannot know the payload mass, it must assume the worst case.
- The 1.6 m/s row exceeds the 1.5 m/s speed ceiling of the example truck and shows the field that would be needed if that ceiling were raised.
- Check the model against measurements. Floor friction, brake wear, temperature, slope and wheel slip all change the real deceleration.

### Functional Safety Architecture

Safety-related control functions are designed per ISO 13849-1. A Performance Level expresses the average probability of dangerous failure per hour:

| PL | Average probability of dangerous failure per hour |
| --- | --- |
| a | $\geq 10^{-5}$ to $< 10^{-4}$ |
| b | $\geq 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | $\geq 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | $\geq 10^{-7}$ to $< 10^{-6}$ |
| e | $\geq 10^{-8}$ to $< 10^{-7}$ |

PL d with a Category 3 structure means the safety function tolerates a single fault and detects faults where practicable, using two channels with cross-monitoring. Achieving it also depends on component reliability (MTTFd), diagnostic coverage (DC) and common-cause failure measures.

```mermaid
flowchart LR
    subgraph APP["Application layer - navigation and fleet, not safety-rated"]
        MAP["Map and localization"] --> PLAN["Path planner"]
        PLAN --> VCMD["Velocity command"]
        FM["Fleet manager"] --> PLAN
    end
    subgraph SAFE["Safety layer - target PL d, Category 3"]
        SC["Safety laser scanner<br/>2 channels, zone sets"] --> SCTRL["Dual-channel safety controller"]
        BUMP["Bumpers / contact edges"] --> SCTRL
        ESTOP["Emergency stop devices"] --> SCTRL
        WL["Safety-related wireless<br/>or fieldbus link"] --> SCTRL
        SPD["Safe speed monitoring<br/>encoders, 2 channels"] --> SCTRL
        VCMD --> SCTRL
        SCTRL --> STO["Safe torque off"]
        SCTRL --> BRK["Brake control"]
        SCTRL --> LIFT["Load-handling interlock"]
        SCTRL --> SIG["Warning signals"]
    end
    STO --> DRV["Drive and motors"]
    BRK --> DRV
```

Design notes:

- Only the safety layer needs to meet the required PL. The navigation stack, fleet manager and perception can fail without compromising safety if the safety layer limits what they can command.
- The safety layer must be able to stop the truck on its own, and no application software should be able to disable it.
- Navigation or localization output cannot be treated as safe information for speed or position unless the safety function independently monitors it with adequate integrity [Inference].
- Zone selection (which protective field and speed limit applies) is itself a safety function and needs the same rigor as the detection function.
- Document the failure reactions: sensor fault, loss of encoder signal, communication loss, controller fault and power loss should each drive a defined safe state.

### Fleet, Traffic and Interface Concerns

- **Fleet management is not a safety function by default.** Dispatching and traffic-control software can improve flow and reduce encounters, but safety claims should not depend on it unless it is designed and verified as a safety function.
- **Wireless links.** If the fleet or a remote device contributes to safety (for example, a wireless emergency stop), the link needs safety-rated communication and a defined loss-of-link reaction.
- **Mixed fleets.** Trucks from different suppliers in the same space need coordinated traffic rules, intersection handling and consistent warning signals. Interface standards for communication between fleet managers and vehicles (such as VDA 5050) address interoperability and do not by themselves provide safety.
- **Map and parameter changes.** Changes to maps, speed zones, payloads or software are modifications that can affect safety and require a documented impact check and re-verification proportionate to the change.
- **Cybersecurity.** The safety layer, configuration tools and wireless links should be protected against unauthorized change. [Inference: ISO 3691-4 is not a cybersecurity standard; apply the relevant security framework such as the IEC 62443 series.]

### Verification and Validation

Verification confirms that each requirement is met. Typical methods are inspection, measurement, functional testing, calculation and analysis.

| Test area | Typical content |
| --- | --- |
| Personnel detection | Test pieces placed in the field at defined positions; truck must stop before contact at maximum speed and load |
| Braking | Stopping distance with minimum and maximum loads, on flat floor and on maximum slope; holding on slope; brake on power loss |
| Speed | Maximum speed and zone speed limits measured and compared to the safety-monitored limits |
| Emergency stop | Function from every device, stop category, reset without restart |
| Fault reactions | Sensor blinding, loss of encoder, loss of communication, controller fault, power loss |
| Operating modes | Mode selection, manual-mode speed limit, enabling device, maintenance mode restrictions |
| Stability | Tilt and dynamic stability with worst-case load, per the applicable stability method |
| Load handling | Interlocks, behavior on power loss, load detection |
| Charging and electrical | Insulation, protection devices, charging interface behavior |
| Information for use | Review of manuals, markings, operating-zone requirements and training material |

**Example**

A functional test specification and trace:

```yaml
- id: VT-03
  requirement: "Personnel detection stops truck before contact at max speed, loaded"
  safety_function: SF-01
  method: functional_test
  setup:
    test_piece: "per standard (verify dimensions and positions in licensed text)"
    payload_kg: 1000
    speed_ms: 1.5
    floor: "dry, representative of site"
  acceptance:
    - "Truck stops with at least the project margin between stop position and test piece"
    - "Measured stopping distance <= calculated protective field length"
  repeat: 10
  record: ["stop_distance_m", "t_response_ms", "floor_mu_estimate"]
```

Practical guidance:

- Repeat tests enough times to reveal variation, and record environmental conditions.
- Re-test after changes to brakes, drives, tires, sensors, firmware, zone configuration or payload limits.
- Keep calibration and test-piece records, and plan periodic re-verification of detection and braking during operation.

### Information for Use and Responsibilities

| Party | Main responsibilities |
| --- | --- |
| Manufacturer | Safe design, verification, instructions, markings, definition of operating-zone requirements and limits of use |
| Integrator | Site risk assessment, configuration (maps, zones, speeds), interfaces with the building and other equipment, commissioning validation |
| User or employer | Prepare and maintain the operating zone, traffic rules, training, maintenance, monitoring and change control |

The information for use should include:

- Intended use, load limits, slope limits and environmental limits.
- Operating-zone requirements and the consequences of non-compliance.
- Meaning of signals, markings and indicators.
- Procedures for manual mode, maintenance mode, recovery after emergency stop and fault.
- Inspection and maintenance schedules for brakes, sensors, bumpers, wheels and battery.
- Training requirements for operators, maintenance staff and people working in the operating zone.
- Residual risks that remain after design and safeguards.

### Common Pitfalls

- **Static protective fields.** A fixed field that ignores speed, load and steering leads to inadequate stopping margin.
- **Overreliance on navigation software.** Planner or perception output is not a safety signal unless independently monitored by the safety layer.
- **Ignoring operating-zone preparation.** Cluttered aisles, bad floors or missing markings undermine any design.
- **Untested payload extremes.** Braking verified only with an empty truck.
- **Unmanaged parameter changes.** Speed or zone changes made in the field without risk review.
- **Weak mode control.** Manual or maintenance mode reachable without secure selection, or with full speed available.
- **Blind spots.** Detection that misses low obstacles, overhanging loads, rear or side motion.
- **Treating fleet software as safety.** Traffic management that is relied on to avoid collisions but is not safety-rated.
- **Skipping re-verification.** Brake wear, floor changes and software updates erode the verified performance.

### Compliance Checklist

1. Confirm the product is within the scope of the applicable edition, and document boundary decisions.
2. Perform a documented ISO 12100 risk assessment across all life phases and modes.
3. Identify safety functions and assign PL and architecture per ISO 13849-1 (or SIL per IEC 62061).
4. Keep the safety layer independent of navigation and fleet software.
5. Size protective fields from a validated stopping model for worst-case load, slope and floor.
6. Define and verify behavior for emergency stop, sensor fault, communication loss and power loss.
7. Secure operating modes and limit manual and maintenance mode risks.
8. Verify stability and load-handling safety.
9. Provide operating-zone requirements and complete information for use.
10. Verify by test on the real truck, and record results traceably.
11. Define change control for software, maps, parameters and payloads.
12. Plan periodic inspection, testing and re-assessment in operation.

**Conclusion**

ISO 3691-4 gives manufacturers, integrators and users a common framework for putting driverless trucks safely among people and other equipment. Its central idea is a robust, independent safety layer with defined performance, combined with a prepared operating environment and verified stopping behavior. For software and robotics engineers, the key lessons are to keep safety functions small and separate from navigation, to design from worst-case physics, to define every fault reaction, and to treat map, parameter and software changes as safety-relevant modifications. The standard is under revision, so confirm the current edition and its regional adoption and legal status before applying this material to a project.

**Related Topics**

- ISO 12100 risk assessment and risk reduction for mobile machinery
- ISO 13849-1 Performance Level determination and validation
- IEC 61496-3 safety laser scanners and protective field configuration
- ISO 13855 positioning of safeguards and approach speeds
- ISO 22915 series stability verification for industrial trucks
- ANSI/RIA R15.08 and ANSI/ITSDF B56.5 for mobile robot and AGV safety in North America
- ISO 13482 and public-zone mobile robot safety
- ISO 10218 and safety of mobile manipulators
- Fleet management, traffic control and interoperability interfaces such as VDA 5050
- Safety-related wireless communication and safe fieldbus profiles
- Cybersecurity for mobile robots under the IEC 62443 series