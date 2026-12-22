## ANSI and A3 Robot Safety Standards (R15.06, R15.08)

ANSI/A3 R15.06 and ANSI/A3 R15.08 are the main US national consensus standards for robot safety in industrial settings. R15.06 covers industrial robot arms and robot systems (cells). R15.08 covers industrial mobile robots (IMRs), including autonomous mobile robots (AMRs). Both are developed by the Association for Advancing Automation (A3), the successor to the Robotic Industries Association (RIA), under American National Standards Institute (ANSI) accredited procedures.

Both series split responsibility across the lifecycle: the **manufacturer** designs a safe robot, the **integrator** builds a safe application around it, and the **user** operates and maintains it safely. Each party hands risk information to the next through documented information for use.

**Key Points**

- R15.06 is the US adoption of the international ISO 10218 series for industrial robots, with an additional US-specific part for users.
- R15.08 is a US-originated series for mobile robots in structured and semi-structured industrial environments where people are trained.
- Both rely on iterative risk assessment, safety-related control performance (such as ISO 13849-1 Performance Levels) and verification and validation evidence.
- Compliance is voluntary unless a law, contract or authority requires it. The standards are widely treated as evidence of recognized good practice.
- Editions change. Confirm the current edition and the scope clauses of each part before using this material.

### Standards Landscape and Roles

| Body or document | Role |
| --- | --- |
| ANSI | Accredits standards developers and approves American National Standards. It does not write the robot safety content itself. |
| A3 (Association for Advancing Automation) | Accredited standards developer for the R15 series. Formed in 2021 from the merger of RIA, AIA and MCMA. |
| ISO/TC 299 | Develops ISO 10218, which R15.06 adopts |
| CSA | Publishes the Canadian counterpart as CSA Z434 |
| OSHA and other authorities | Set legal duties. They do not publish a dedicated robot design standard, and consensus standards support compliance arguments [Unverified: confirm current OSHA guidance references] |

- The Robotic Industries Association was absorbed into A3 in 2021 along with two other trade associations. Older documents carry the designation ANSI/RIA, and current ones use ANSI/A3. [ansi](https://blog.ansi.org/ansi/machinery-safety/robots-artificial-intelligence/ansi-a3-r15-06-2025-robot-safety/?amp=1)
- The Canadian Standards Association planned to publish the two ISO parts as Z434. [automate](https://www.automate.org/robotics/industry-insights/ansi-a3-publish-revised-r15-06-industrial-robot-safety-standard/anc)
- A consensus standard is not a law. It becomes mandatory only when a regulation, contract, insurer or customer specification requires it.

### Status and Edition History

| Standard | Status (from sources retrieved) |
| --- | --- |
| ANSI/RIA R15.06-2012 | Combined ISO 10218-1 and ISO 10218-2 into one US standard; replaced by the 2025 revision. |
| ANSI/A3 R15.06-2025 (Parts 1 and 2) | Published in September 2025 as the revised US industrial robot safety standard. It is the US national adoption of ISO 10218 Parts 1 and 2. |
| ANSI/A3 R15.06-3-2025 (Part 3) | A combined document covering Parts 1, 2 and 3 was published on October 29, 2025. Part 3 is original US work, not an ISO adoption. |
| ANSI/A3 R15.08-1-2020 (R2026) | Reaffirmed in 2026 with no technical differences from the 2020 text. |
| ANSI/A3 R15.08-2-2023 | Covers requirements for IMR systems and IMR applications. |
| ANSI/A3 R15.08-3-2026 | Covers use of IMR applications, addressing user responsibilities. [What Is ANSI/A3 R15.06-2025 / ANSI/A3 R15.06-3-2025? +7](https://blog.ansi.org/ansi/machinery-safety/robots-artificial-intelligence/ansi-a3-r15-06-2025-robot-safety/) |

- ISO 10218-1:2025 and ISO 10218-2:2025 were published jointly in January 2025, and the US standard was adapted from them. [automate](https://www.automate.org/robotics/industry-insights/ansi-a3-publish-revised-r15-06-industrial-robot-safety-standard/anc)
- Standards can be amended, reaffirmed or revised after this review. Verify the current designation with A3 or the ANSI webstore.

### Relationship Map

```mermaid
flowchart TD
    ISO["ISO 10218-1:2025 and -2:2025<br/>Industrial robots and robot systems"] --> R1506["ANSI/A3 R15.06-2025<br/>Parts 1 and 2: US adoption"]
    R1506P3["ANSI/A3 R15.06-3-2025<br/>Part 3: users, US-original"] --> R1506
    ISO --> CSA["CSA Z434<br/>Canadian counterpart"]
    A12100["ISO 12100<br/>Risk assessment principles"] --> ISO
    A13849["ISO 13849-1 / IEC 62061<br/>Safety-related control"] --> ISO
    A13849 --> R1508
    A12100 --> R1508
    R1508["ANSI/A3 R15.08 Parts 1-3<br/>Industrial mobile robots"] --> MM["Mobile manipulators<br/>Type C: R15.08 plus R15.06 aspects"]
    R1506 --> MM
    B565["ANSI/ITSDF B56.5<br/>Guided industrial vehicles"] -. "related vehicle standard" .-> R1508
    I3691["ISO 3691-4<br/>Driverless industrial trucks"] -. "international counterpart" .-> R1508
```

### ANSI/A3 R15.06 Industrial Robots and Robot Systems

#### Structure

| Part | Audience | Focus |
| --- | --- | --- |
| Part 1 | Robot manufacturers | Safety requirements for the robot itself, including safety functions, classification and test methods |
| Part 2 | Integrators | Safety of robot applications and cells: layout, safeguarding, installation, operation, maintenance and decommissioning |
| Part 3 | Users | Safe use of robot cells: operation, risk assessment and personnel safety in the workplace |

Part 1 covers the robot, including its manufacture, remanufacture and rebuilding; Part 2 covers integration into a workplace or cell; Part 3 addresses users. [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-06-2025-robot-safety/?amp=1)

#### What Changed in the 2025 Edition

- Functional safety requirements are clearer, so they are explicit instead of implied. [automate](https://www.automate.org/news/new-ansi-a3-r15-06-2025-american-national-standard-for-industrial-robot-safety-now-available-for-purchase)
- Guidance for collaborative applications now sits in the standard, consolidating content from ISO/TS 15066. [automate](https://www.automate.org/news/new-ansi-a3-r15-06-2025-american-national-standard-for-industrial-robot-safety-now-available-for-purchase)
- New material on end-effectors and manual load/unload procedures is derived from two ISO technical reports (ISO/TR 20218-1 and -2). [automate](https://www.automate.org/news/new-ansi-a3-r15-06-2025-american-national-standard-for-industrial-robot-safety-now-available-for-purchase)
- Robot classifications were updated, with matching safety functions and test methods. [automate](https://www.automate.org/news/new-ansi-a3-r15-06-2025-american-national-standard-for-industrial-robot-safety-now-available-for-purchase)
- Cybersecurity is brought into safety planning, so cyber threats are part of safety risk considerations. [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-06-2025-robot-safety/)
- The documents grew substantially: ISO 10218-1 from about 50 to 95 pages, ISO 10218-2 from about 72 to 223, and the US standard from about 162 to 374. [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-06-2025-robot-safety/?amp=1)

#### Core Terminology

| Term | Meaning (paraphrased) |
| --- | --- |
| Robot | Programmable, multi-axis manipulator for industrial use |
| Robot system | Robot plus end-effector, workpiece and equipment needed for the task |
| Robot cell | Robot system with its safeguards and surrounding equipment |
| Restricted space | Portion of the maximum space that the robot's limiting devices restrict it to |
| Safeguarded space | Space protected by safeguards (fences, interlocks, sensors) |
| Safety function | Control function whose failure could raise risk, with a defined required reliability |
| Performance Level (PL) | ISO 13849-1 measure (a–e) of the reliability of a safety function |
| Protective stop | Stop triggered by a safeguard or safety function, usually resumable |
| Emergency stop | Manually triggered stop with priority over other functions |

#### Risk Assessment

The standards require iterative risk assessment per ISO 12100. The assessment:

1. Defines limits of the robot system, tasks, users and foreseeable misuse for each life phase (installation, teaching, automatic operation, maintenance, cleaning, decommissioning).
2. Identifies hazards, including mechanical (impact, crushing, ejection), electrical, thermal, end-effector hazards, workpiece hazards and control failures.
3. Estimates and evaluates risk, then reduces it in priority order: inherently safe design, safeguarding, then information for use.
4. Is repeated whenever the robot, tool, task, layout, software or user changes.

**Example**

A hazard register entry for a robot cell:

```yaml
- id: RC-014
  hazard: "Operator enters cell to clear a jam while robot cycle can resume"
  phase: maintenance
  persons: ["operator", "maintenance technician"]
  measures:
    - type: safeguarding
      detail: "Interlocked access door; opening triggers protective stop (PL d / Cat 3)"
    - type: safeguarding
      detail: "Restart requires deliberate reset from outside the safeguarded space"
    - type: information
      detail: "Lockout procedure and signage; training record required before access"
  verification: ["T-021 interlock functional test", "T-022 restart-behavior test"]
```

#### Safety Functions and Performance Requirements

| Safety function | Purpose |
| --- | --- |
| Emergency stop | Stops hazardous motion on demand, stop category 0 or 1 per IEC 60204-1 |
| Protective stop | Stops motion when a safeguard is triggered |
| Safety-rated monitored stop | Robot stops and is monitored while stationary, so a person can work nearby |
| Safety-rated speed limit | Limits speed of the tool center point or axes |
| Safety-rated position/axis limiting | Restricts the robot to a defined space |
| Enabling device | Three-position device so motion in manual mode needs deliberate, graded operator input |
| Mode selection | Secure selection among automatic, manual and other modes |
| Hand guiding | Operator guides the robot by hand under safety-rated conditions |
| Speed and separation monitoring | Keeps a protective distance between robot and person |
| Power and force limiting | Limits contact force and pressure to permissible levels |

Industrial robot standards have long expected these functions to meet PL d with Category 3 (or an equivalent SIL under IEC 62061) unless the risk assessment justifies something different [Unverified: confirm the exact function-by-function requirements in the 2025 edition]. ISO 13849-1 expresses a PL as the average probability of dangerous failure per hour:

| PL | Average probability of dangerous failure per hour |
| --- | --- |
| a | $\geq 10^{-5}$ to $< 10^{-4}$ |
| b | $\geq 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | $\geq 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | $\geq 10^{-7}$ to $< 10^{-6}$ |
| e | $\geq 10^{-8}$ to $< 10^{-7}$ |

PL d with Category 3 means the function tolerates a single fault and detects faults where practicable, using two channels with cross-monitoring, adequate component reliability (MTTFd), diagnostic coverage (DC) and measures against common-cause failure.

#### Operating Modes

| Mode | Typical safety considerations |
| --- | --- |
| Automatic | Safeguards active, persons excluded from the safeguarded space or protected by a collaborative method |
| Manual reduced speed (teach) | Person near the robot, enabling device required, low speed limit; an upper limit of 250 mm/s has long been associated with this mode [Unverified: confirm the value in the current edition] |
| Manual high speed | Restricted use, extra conditions on who may be present and on enabling devices |
| Maintenance | Energy isolation, lockout, secure mode selection |

#### Safeguarding and Safe Distance

Common safeguards are fixed guards, interlocked guards, light curtains, area scanners, pressure-sensitive mats and two-hand controls. A sensing device must be placed far enough from the hazard that the robot stops before a person can reach it. The general formula from ISO 13855 is:

$$S = K \cdot T + C$$

where $S$ is the minimum distance, $K$ is the assumed approach speed of the human body (1,600 mm/s is a typical value for walking approach), $T$ is the total stopping time of the system including sensor response, and $C$ is an additional intrusion distance that depends on the sensing device and its detection capability. Check the standard for the correct $K$ and $C$ values for each case.

#### Collaborative Operation

Four collaborative methods are recognized, and the 2025 documents bring in the detail previously held in ISO/TS 15066:

1. Safety-rated monitored stop
2. Hand guiding
3. Speed and separation monitoring (SSM)
4. Power and force limiting (PFL)

A "collaborative robot" is not inherently safe. Safety depends on the whole application, including the tool, workpiece, speed and the person's body region exposed.

**Speed and separation monitoring.** The protective separation distance combines human motion, robot motion and uncertainty:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

with the terms:

- $S_h = K_h\,(T_r + T_s)$: distance the human moves during the robot's reaction and stopping time, with human speed $K_h$ (about 1.6 m/s is commonly used).
- $S_r = v_r\,T_r$: distance the robot moves toward the person during its reaction time.
- $S_s$: robot stopping distance.
- $C$: intrusion distance.
- $Z_d$ and $Z_r$: position uncertainty of the person (sensor) and of the robot.

A simple model for a robot with constant stopping deceleration $a$ is $T_s = v_r/a$ and $S_s = v_r^2/(2a)$. This is a simplified design estimate. Real stopping data must come from measurement.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img">
<title>Protective Separation Distance Components (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Protective Separation Distance Components (svg_diagram)</text>
<rect x="10" y="70" width="26" height="50" fill="#9b9b9b" fill-opacity="0.5" stroke="currentColor" stroke-width="1.5" />
<text x="23" y="62" text-anchor="middle" font-size="11" fill="currentColor">Robot</text>
<rect x="40" y="70" width="256" height="50" fill="#4f6bed" fill-opacity="0.45" stroke="#2b3f9e" stroke-width="1.5" />
<rect x="296" y="70" width="40" height="50" fill="#27ae60" fill-opacity="0.45" stroke="#1e8449" stroke-width="1.5" />
<rect x="336" y="70" width="20" height="50" fill="#f2994a" fill-opacity="0.55" stroke="#d9772b" stroke-width="1.5" />
<rect x="356" y="70" width="160" height="50" fill="#9b51e0" fill-opacity="0.40" stroke="#7d3cb5" stroke-width="1.5" />
<rect x="516" y="70" width="80" height="50" fill="#2d9cdb" fill-opacity="0.45" stroke="#1f78a8" stroke-width="1.5" />
<rect x="596" y="70" width="16" height="50" fill="#eb5757" fill-opacity="0.50" stroke="#c0392b" stroke-width="1.5" />
<circle cx="648" cy="95" r="10" fill="currentColor" fill-opacity="0.6" />
<text x="648" y="62" text-anchor="middle" font-size="11" fill="currentColor">Person</text>
<line x1="40" y1="140" x2="612" y2="140" stroke="currentColor" stroke-width="1.5" marker-start="url(#dim)" marker-end="url(#dim)" />
<text x="326" y="162" text-anchor="middle" font-size="12" fill="currentColor">S_p = 0.715 m at v_robot = 0.50 m/s (illustrative)</text>
<rect x="40" y="198" width="12" height="12" fill="#4f6bed" fill-opacity="0.6" />
<text x="60" y="209" font-size="12" fill="currentColor">S_h: human motion during reaction + stop (0.320 m)</text>
<rect x="40" y="222" width="12" height="12" fill="#27ae60" fill-opacity="0.6" />
<text x="60" y="233" font-size="12" fill="currentColor">S_r: robot motion during reaction (0.050 m)</text>
<rect x="40" y="246" width="12" height="12" fill="#f2994a" fill-opacity="0.7" />
<text x="60" y="257" font-size="12" fill="currentColor">S_s: robot stopping distance (0.025 m)</text>
<rect x="380" y="198" width="12" height="12" fill="#9b51e0" fill-opacity="0.6" />
<text x="400" y="209" font-size="12" fill="currentColor">C: intrusion distance (0.200 m)</text>
<rect x="380" y="222" width="12" height="12" fill="#2d9cdb" fill-opacity="0.6" />
<text x="400" y="233" font-size="12" fill="currentColor">Z_d: human position uncertainty (0.100 m)</text>
<rect x="380" y="246" width="12" height="12" fill="#eb5757" fill-opacity="0.7" />
<text x="400" y="257" font-size="12" fill="currentColor">Z_r: robot position uncertainty (0.020 m)</text>
<text x="350" y="300" text-anchor="middle" font-size="12" fill="currentColor">Segment widths are proportional to the example values</text>
</svg>

**Example**

A reference calculation (illustrative, with assumed parameters, and not a validated safety tool):

```python
import math
from dataclasses import dataclass


@dataclass(frozen=True)
class SsmParams:
    k_h: float = 1.6      # m/s, assumed human approach speed
    t_r: float = 0.10     # s, sensing + processing + brake reaction
    a_stop: float = 5.0   # m/s^2, assumed constant stopping deceleration
    c_intr: float = 0.20  # m, intrusion distance
    z_d: float = 0.10     # m, human position uncertainty
    z_r: float = 0.02     # m, robot position uncertainty


def separation_distance(p: SsmParams, v_robot: float) -> float:
    """Protective separation distance S_p for a robot approaching at v_robot."""
    t_s = v_robot / p.a_stop
    s_h = p.k_h * (p.t_r + t_s)
    s_r = v_robot * p.t_r
    s_s = v_robot * v_robot / (2.0 * p.a_stop)
    return s_h + s_r + s_s + p.c_intr + p.z_d + p.z_r


def max_speed(p: SsmParams, s_avail: float) -> float:
    """Highest robot speed for which S_p fits within the available distance."""
    c0 = p.k_h * p.t_r + p.c_intr + p.z_d + p.z_r   # constant term
    b = p.k_h / p.a_stop + p.t_r                     # linear coefficient
    q = 1.0 / (2.0 * p.a_stop)                       # quadratic coefficient
    usable = s_avail - c0
    if usable <= 0.0:
        return 0.0
    return (-b + math.sqrt(b * b + 4.0 * q * usable)) / (2.0 * q)


if __name__ == "__main__":
    p = SsmParams()
    print(f"{'v_robot':>14}{'S_p':>12}")
    for v in (0.0, 0.25, 0.5, 1.0, 1.5):
        print(f"{v:>10.2f} m/s{separation_distance(p, v):>10.3f} m")
    for s in (0.90, 0.50):
        print(f"max speed for {s:.2f} m separation: {max_speed(p, s):.3f} m/s")
```

**Output**

```text
       v_robot         S_p
      0.00 m/s     0.480 m
      0.25 m/s     0.591 m
      0.50 m/s     0.715 m
      1.00 m/s     1.000 m
      1.50 m/s     1.335 m
max speed for 0.90 m separation: 0.834 m/s
max speed for 0.50 m separation: 0.047 m/s
```

**Key Points**

- The required separation grows with robot speed, so a dynamic speed limit tied to measured distance is the basis of SSM.
- When the available distance is close to the constant terms (human motion plus uncertainties), the permitted robot speed falls toward zero.
- Real implementations need safety-rated sensing and speed monitoring, validated stopping data and a worst-case treatment of uncertainties.

**Power and force limiting.** PFL limits the contact force and pressure a robot can apply to specific body regions. For a transient contact between a robot and a human body region, a common energy-transfer model gives the maximum relative speed:

$$v_{rel,max} = \frac{F_{max}}{\sqrt{\mu\,k}}, \qquad \mu = \left(\frac{1}{m_H} + \frac{1}{m_R}\right)^{-1}$$

where $F_{max}$ is the permissible force for the body region, $k$ is the effective spring constant of the body region, $m_H$ is the effective mass of the human body region and $m_R$ is the effective mass of the robot (including tool and payload). With illustrative values $F_{max} = 140$ N, $k = 75{,}000$ N/m, $m_H = 2$ kg and $m_R = 8$ kg, the reduced mass is $\mu = 1.6$ kg and $v_{rel,max} \approx 140/\sqrt{1.6 \times 75{,}000} \approx 0.40$ m/s. These numbers are for demonstration only. Use the body-region tables from the standard, and measure contact force and pressure on the real application. The sharp edges and payload of the tool often dominate the result.

#### End-Effectors, Manual Load/Unload and Tools

The 2025 edition treats the end-effector and workpiece as part of the hazard, not an afterthought. Typical considerations:

- Grippers and tools can create crushing, cutting, thermal or ejection hazards that a "collaborative" robot arm does not remove.
- Loss of power, air or vacuum must not drop or release a hazardous workpiece unexpectedly.
- Manual load/unload stations need defined handover zones, protective devices and safe-state behavior while a person's hands are in the robot's reach.

#### Cybersecurity as Safety

The 2025 edition requires robots and robot systems to treat cyber threats as part of overall safety risk. In practice: [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-06-2025-robot-safety/)

- Include unauthorized modification of safety parameters, safety program or network traffic as hazard causes in the risk assessment.
- Protect programming interfaces, remote access and update channels, and restrict who can change safety configuration.
- Treat security incidents as events that can trigger re-assessment.
- Align with an industrial security framework such as the IEC 62443 series [Inference: the standard asks for consideration of cyber threats, and the specific security framework is the project's choice].

#### Verification, Validation and Information for Use

- **Verification** shows each safety requirement is met. Typical methods are inspection, measurement, functional test (for example stop-time measurement), analysis and, for PL claims, calculation and fault testing.
- **Validation** shows the safety measures achieve the risk reduction intended, in the real cell with real tools and workpieces.
- **Information for use** covers installation, operation, teaching, maintenance, lockout, safeguard checks, training and residual risks.
- Keep safety-configuration records (zones, speed limits, safety program versions) under change control.

### ANSI/A3 R15.08 Industrial Mobile Robots

#### Series Structure

- Part 1 sets safety requirements for the industrial mobile robot the manufacturer produces. [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-08-1-2020-r2026-mobile-robot-safety/)
- Part 2 sets safety requirements for IMRs adapted to particular applications and deployed in a specific operating environment, and for groups of IMRs operating as a system, called an industrial mobile robot fleet (IMRF). [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-08-1-2020-r2026-mobile-robot-safety/)
- Part 3 describes user responsibilities for safe operation of IMR applications in the specific operating environment. [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-08-1-2020-r2026-mobile-robot-safety/)

#### Scope and Environment

- "Industrial" here covers production of goods and related services and environments, such as manufacturing, laboratories, pharmaceutical sites, warehousing, distribution and logistics, including workplaces not traditionally called industrial. [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-08-1-2020-r2026-mobile-robot-safety/?amp=1)
- The guidance is aimed mainly at structured and semi-structured industrial environments where the people interacting with the robots have been trained in safe interaction. [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-08-1-2020-r2026-mobile-robot-safety/?amp=1)
- In Part 3, "mobile" refers to ground-based systems that can navigate and traverse horizontal surfaces or a series of horizontal surfaces, such as steps or stairs. Excluded are airborne and waterborne systems, systems permanently mounted on rails or gantries, platforms operated only by continuous manual control, and non-industrial mobile robots. [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-08-3-2026-industrial-mobile-robot/?amp=1)
- Mobile robots intended for the general public in non-industrial settings fall outside this scope and need different standards [Inference: for example public-zone service robot standards such as ISO 13482].

#### IMR Types

| Type | Description (paraphrased) |
| --- | --- |
| Type A | An autonomous mobile robot without attachments. |
| Type B | IMR with attachments, such as lifting, conveying or towing devices |
| Type C | IMR carrying a manipulator (a mobile manipulator) [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-08-2-2023-industrial-mobile-robots/) |

Part 3 applies to systems and applications of Type A, B and C as described in Part 1. [ansi](https://blog.ansi.org/ansi/machinery-safety/robots-artificial-intelligence/ansi-a3-r15-08-3-2026-industrial-mobile-robot/)

#### Part 1: Manufacturer Requirements

- Part 1 describes the basic hazards of IMRs in an industrial environment and gives requirements to eliminate or adequately reduce the associated risks. [ansi](https://blog.ansi.org/?p=190831)
- It stresses that safety should be designed in from the start, that risk assessment is iterative, and that information for use must be passed to the integrator and the end user. [ansi](https://webstore.ansi.org/standards/ria/ANSIA3R15082020R2026)
- Typical design topics include personnel detection and stopping performance, speed limitation, safe stopping on loss of control or power, emergency stop, stability, operating modes, warning devices, load handling, battery and charging safety, and safety-related control performance per ISO 13849-1 or IEC 62061 [Inference: summarized from the structure of IMR safety standards; confirm each requirement in the licensed text].

#### Part 2: Integrator Requirements

- Part 2 provides safety requirements for integrating, configuring and customizing an IMR or fleet, including its interaction with machinery, workstations, conveyors and workers. [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-08-2-2023-industrial-mobile-robots/)
- Integrators must perform an application-level risk assessment that considers the operating environment, the traffic of people and vehicles, interfaces to doors, lifts and conveyors, fleet behavior and the configuration they apply (maps, zones, speed limits).
- Information from the manufacturer's risk assessment is an input to the integrator's work, and the integrator hands residual risk information on to the user.

#### Part 3: User Requirements

- Part 3 expects users to carry out a risk assessment, implement and maintain the risk reduction measures it identifies, and keep the assessment documented. These duties continue when the user changes the robot, the application or the environment after the original supplier's deployment. [ansi](https://blog.ansi.org/ansi/machinery-safety/robots-artificial-intelligence/ansi-a3-r15-08-3-2026-industrial-mobile-robot/)
- It also addresses training and safe work procedures, based on information from the manufacturer and integrator. [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-08-3-2026-industrial-mobile-robot/?amp=1)

```mermaid
flowchart LR
    M["Manufacturer<br/>R15.08-1: safe IMR design,<br/>risk assessment, information for use"] -->|"residual risk and limits of use"| I["Integrator<br/>R15.08-2: application and fleet,<br/>configuration, interfaces"]
    I -->|"application risk assessment,<br/>operating-environment requirements"| U["User<br/>R15.08-3: risk assessment,<br/>procedures, training, maintenance"]
    U -->|"incidents, changes, feedback"| I
    I -->|"design feedback"| M
    U --> C["Change management:<br/>new routes, payloads, speeds,<br/>software or layout trigger re-assessment"]
    C --> I
```

#### Mobile Stopping and Detection Design

Mobile-robot detection fields must be sized from the stopping distance. A simple model for stopping distance at speed $v$, response time $t_r$ and deceleration $a$ is:

$$s_{stop} = v\,t_r + \frac{v^2}{2a}, \qquad a = \min\left(\frac{F_{brake}}{m_{robot} + m_{load}},\ \mu g\right)$$

The required protective field length adds sensor tolerance and a margin. Deceleration falls as payload mass grows and is limited by friction between wheel and floor, so a field sized for an empty robot is not safe when the robot is loaded. This model is a design estimate. The standards require verification of stopping performance on the real robot with representative loads, floors and slopes.

#### Mobile Manipulators

A robot arm on a mobile base (Type C) combines two hazard sources: a moving vehicle and a manipulator with its tool and payload. The practical approach is to treat both standards as applicable to their respective parts, and to perform a combined risk assessment that covers:

- Arm motion while the base is stationary and while it moves.
- Tool and payload hazards, including payload falling during base motion.
- Stability when the arm is extended with a load.
- Switching of safety fields and speed limits according to arm pose and base motion.
- Interaction with people at pick and place stations.

Commercial standard bundles for mobile robot work pair R15.08-1 with R15.06, ANSI/ITSDF B56.5 and ISO 3691-4, which reflects how these documents are used together. [ansi](https://blog.ansi.org/ansi/ansi-a3-r15-08-1-2020-r2026-mobile-robot-safety/)

### Choosing Applicable Standards

The helper below is an illustrative decision aid. Scope decisions must come from reading the scope and exclusion clauses of each standard for your product and market, and boundary cases need documented rationale.

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class System:
    name: str
    mobile: bool
    has_manipulator: bool
    industrial_env: bool = True
    trained_people_only: bool = True
    solely_manual_control: bool = False


def candidate_standards(s: System) -> list:
    if not s.mobile:
        return ["ANSI/A3 R15.06 (Parts 1-3)", "ISO 10218-1/-2"]
    if s.solely_manual_control:
        return ["Outside R15.08 scope: review machinery/vehicle-specific rules"]
    if not (s.industrial_env and s.trained_people_only):
        return ["Outside R15.08 scope: review public-zone and consumer-product standards"]
    out = ["ANSI/A3 R15.08 (Parts 1-3)", "ISO 3691-4",
           "ANSI/ITSDF B56.5 (check applicability)"]
    if s.has_manipulator:
        out.append("ANSI/A3 R15.06 (manipulator aspects)")
    return out


if __name__ == "__main__":
    cases = [
        System("6-axis welding cell", mobile=False, has_manipulator=True),
        System("Warehouse pallet AMR", mobile=True, has_manipulator=False),
        System("AMR with arm", mobile=True, has_manipulator=True),
        System("Lobby delivery robot", True, False,
               industrial_env=False, trained_people_only=False),
        System("Remote-controlled crawler", True, False, solely_manual_control=True),
    ]
    for c in cases:
        print(f"{c.name}:")
        for item in candidate_standards(c):
            print(f"  - {item}")
```

**Output**

```text
6-axis welding cell:
  - ANSI/A3 R15.06 (Parts 1-3)
  - ISO 10218-1/-2
Warehouse pallet AMR:
  - ANSI/A3 R15.08 (Parts 1-3)
  - ISO 3691-4
  - ANSI/ITSDF B56.5 (check applicability)
AMR with arm:
  - ANSI/A3 R15.08 (Parts 1-3)
  - ISO 3691-4
  - ANSI/ITSDF B56.5 (check applicability)
  - ANSI/A3 R15.06 (manipulator aspects)
Lobby delivery robot:
  - Outside R15.08 scope: review public-zone and consumer-product standards
Remote-controlled crawler:
  - Outside R15.08 scope: review machinery/vehicle-specific rules
```

### Related Standards

| Standard | Relevance |
| --- | --- |
| ISO 10218-1 / -2 | International industrial robot standards that R15.06 adopts |
| ISO/TS 15066 | Collaborative robot technical specification, now consolidated into the 2025 industrial robot documents |
| ISO/TR 20218-1 / -2 | Technical reports on end-effectors and manual load/unload |
| ISO 3691-4 | International driverless industrial truck standard, counterpart to R15.08 for vehicles |
| ANSI/ITSDF B56.5 | US safety standard for guided industrial vehicles and automated functions of manned vehicles [Unverified: confirm current edition and title] |
| ISO 13849-1 / IEC 62061 | Functional safety of machinery control systems |
| ISO 12100 | Risk assessment and risk reduction principles |
| ISO 13855 | Positioning of safeguards relative to approach speeds |
| NFPA 79 | Electrical standard for industrial machinery in the US |
| ANSI B11.19 | Safeguarding of machine tools, widely used for safeguard selection in the US [Unverified: confirm applicability to the product] |
| UL 1740 and UL 3100 | Product-safety standards for robotic equipment and automated mobile platforms; catalogues show an automated mobile platform standard with a 2026 publication date [Unverified: confirm designation and scope] |
| IEC 62443 series | Industrial automation and control system security |
| CSA Z434 | Canadian counterpart of the industrial robot standards |

### Regulatory Context

- OSHA has no dedicated robot design standard. Employers remain responsible under general duty and machine-specific rules such as machine guarding and lockout requirements. Consensus standards such as R15.06 and R15.08 are used as evidence of recognized practice [Unverified: confirm current OSHA citations and guidance].
- State and local rules, insurer requirements and customer specifications can make R15.06 or R15.08 contractually binding.
- For international sales, robots usually also need to meet the destination's rules, such as the EU Machinery Directive or Regulation with harmonized standards, which is where ISO 10218 and ISO 3691-4 matter.
- Authorities having jurisdiction and third-party certification bodies decide how R15 conformity is demonstrated in a given market.

### Software and Controls Engineering Implications

Safety standards translate into concrete software and controls practices:

| Practice | Why it matters |
| --- | --- |
| Separate safety-rated logic from application code | Only the safety layer needs the required PL, which keeps verification tractable |
| Treat safety configuration as controlled data | Zones, speed limits and thresholds are safety-relevant. Version them, review them and record who changed what |
| Verify safety configuration after every change | Use checksums or signatures where the platform supports them, and rerun functional tests |
| Design explicit fault reactions | Sensor loss, communication loss and invalid inputs need defined safe behavior |
| Keep perception and planning non-safety unless certified | AI-based perception can reduce risk, but the safety function must be independent and bounded [Inference] |
| Include cybersecurity in the safety case | Unauthorized changes to safety logic or parameters are a hazard cause |
| Maintain traceability from hazard to test | Each risk reduction measure needs a requirement, an implementation and a verification record |
| Plan change management | New payloads, routes, tools, speeds, maps or firmware may trigger re-assessment and retest |
| Log safety events | Stops, bypasses, faults and near misses provide data for risk reviews |

### Common Pitfalls

- **Treating "collaborative" as "safe."** The tool, workpiece, speed and exposed body region decide whether contact is acceptable.
- **Ignoring end-effector and payload hazards.** A force-limited arm with a sharp or heavy tool can still injure.
- **Static detection fields on mobile robots.** Stopping distance depends on speed, load and floor condition.
- **Unmanaged configuration changes.** Edited safety zones or speeds without re-verification.
- **Skipping the integrator and user risk assessments.** A compliant robot placed in a poor layout can still be unsafe.
- **Overlooking mobile manipulators.** Using only an arm standard or only a vehicle standard leaves gaps.
- **Assuming scope without reading it.** Public-zone robots, remote-controlled platforms and rail-mounted systems may fall outside R15.08.
- **Treating the standard as a checklist.** The core requirement is a justified, documented risk assessment and evidence that the measures work.
- **Out-of-date editions.** Contracts, certifications and internal procedures may still point to superseded documents.

### Compliance Checklist

1. Identify the correct standard for each system part (arm, vehicle, tool, fleet) and document scope decisions.
2. Confirm which edition applies to the contract, the market and the certification route.
3. Perform and document an ISO 12100 style risk assessment for each life phase, user group and task.
4. Define safety functions with required PL (or SIL) and architecture, and verify them.
5. Design and verify safeguards, safe distances and, for mobile robots, stopping and detection performance with worst-case loads.
6. For collaborative applications, document the method used (monitored stop, hand guiding, SSM or PFL) and the measured evidence.
7. Evaluate end-effector, workpiece and load/unload hazards.
8. Include cybersecurity in the hazard analysis and protect safety configuration.
9. Validate the complete cell or application in its real environment.
10. Supply complete information for use to the next party in the chain (manufacturer to integrator to user).
11. Put in place change management so modifications trigger re-assessment.
12. Train users and maintain records of tests, inspections, incidents and updates.

**Conclusion**

ANSI/A3 R15.06 and R15.08 give US manufacturers, integrators and users a structured approach to robot safety, with R15.06 anchored to the international ISO 10218 series and R15.08 addressing the specific hazards of mobile robots. Both rest on the same foundations: iterative risk assessment, well-defined safety functions, verification and validation, and a clear hand-off of risk information across the lifecycle. The 2025 industrial robot revision brings explicit functional safety, collaborative application guidance, end-effector considerations and cybersecurity into the core standard. The R15.08 series now spans manufacturer, integrator and user parts. Engineers should confirm current editions and scope clauses, then use the standards to build traceable, change-controlled safety evidence.

**Related Topics**

- ISO 10218-1 and ISO 10218-2 industrial robot safety requirements
- ISO/TS 15066 collaborative robot contact force and pressure limits
- ISO 13849-1 Performance Level calculation and validation
- IEC 62061 and SIL-based machinery functional safety
- ISO 3691-4 driverless industrial trucks
- ANSI/ITSDF B56.5 guided industrial vehicle safety
- ISO 13855 safe distance calculations for safeguards
- Safety laser scanners and IEC 61496 protective sensing
- IEC 62443 cybersecurity for industrial automation systems
- EU Machinery Regulation and harmonized standards for robot market access
- Risk assessment methods for mobile manipulators