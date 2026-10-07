## ISO 10218 and ISO/TS 15066 Requirements for End-Effectors


### Overview

An **end-effector** is the accessory device or tool attached to the robot wrist or tool mounting plate so the robot can perform its task. Grippers, welding guns, spray guns, inspection cameras, adhesive dispensers, and power tools are all examples, and end-effectors are also called end-of-arm tooling (EOAT). A **gripper** is the subtype designed for seizing and holding workpieces. The 2025 edition of ISO 10218-1 defines these terms and notes that end-effectors are sometimes called end-of-arm tooling. Once an end-effector is added to an industrial robot, the result is a robot system, and with a workpiece and program it becomes the *robot application* that safety standards assess. [iteh](https://cdn.standards.iteh.ai/samples/73933/b5387b20934848a48b4518c9b2e5455d/ISO-10218-1-2025.pdf)

Two standards families govern end-effector safety in collaborative robotics:

- **ISO 10218** (Robotics — Safety requirements), in two parts: Part 1 for the robot itself and Part 2 for robot applications and cells.
- **ISO/TS 15066:2016**, the technical specification that defined collaborative operation requirements and body-region biomechanical limits.

These documents have been merged. ISO/TS 15066:2016 no longer exists as a standalone specification, because its collaborative-application requirements, including power and force limiting, were consolidated into the ISO 10218 series with the 2025 revision. Because human-robot collaboration relates to the application rather than to the robot alone, most of the requirements of ISO/TS 15066 were incorporated into ISO 10218-2:2025. Anything that still cites ISO/TS 15066:2016 in a specification or risk assessment should be updated to reference the current ISO 10218 editions. Older systems designed under the 2011 editions plus the technical specification remain in service, so both frameworks appear in practice. [evsint](https://www.evsint.com/?p=9433)[iteh](https://cdn.standards.iteh.ai/samples/73933/b5387b20934848a48b4518c9b2e5455d/ISO-10218-1-2025.pdf)

**Key Points**

- Requirements apply to the **application**, not to the gripper catalog entry. A tool described as "collaborative" is only a component, and the integrator's risk assessment decides whether the application is acceptable.
- The 2025 revision gives end-effectors more explicit treatment than before. Part 2 now includes guidance on end-effectors and manual load and unload tasks, and it addresses dropped loads, sharp tools, and pinch hazards explicitly in the integrator's risk assessment. [inmotion](https://www.inmotion.global/blog/iso-10218-2025-update/)
- Core design themes are: no sharp or hazardous surfaces at contact points, limited and controlled clamping force, retained or safely released payloads on power loss, a way to release trapped body parts, correct tool identification and exchange, accurate payload data, and safety functions with adequate performance level.
- Compliance is shown by risk assessment, design measures, **validation by measurement**, documentation, and revalidation when tooling changes.
- Clause numbers, limit values, and robot class definitions differ between editions. Treat the specific numbers in this document as illustrative and confirm them in the edition that applies to your market and project.

### Standards Landscape

| Document | Scope | Relevance to end-effectors |
| --- | --- | --- |
| ISO 10218-1 (2025) | Safety requirements for the industrial robot (manufacturer) | Definitions of end-effector and gripper, robot-level safety functions, mechanical interface expectations, robot classes |
| ISO 10218-2 (2025) | Industrial robot applications and robot cells (integrator) | Application and cell risk assessment, end-effector requirements, collaborative operation, safety functions, information for use |
| ISO/TS 15066:2016 | Collaborative robot systems (historic technical specification) | Collaborative modes and body-region force and pressure limits, now largely absorbed into ISO 10218-2:2025 |
| ISO/TR 20218-1 and -2 | Technical reports on end-effectors (gripper systems) and manual load/unload stations | Their content was integrated into the revised ISO 10218 parts, according to a seminar provider's summary of the changes. |
| ISO 12100 | General principles for risk assessment and risk reduction | Method for hazard identification and risk reduction hierarchy |
| ISO 13849-1, IEC 62061 | Functional safety of control systems | Performance level (PL) or safety integrity level (SIL) of tool safety functions |
| ISO 13854 | Minimum gaps to avoid crushing of body parts | Gap sizing between jaws, tool, and fixtures |
| ISO 13855, ISO 13857 | Positioning of safeguards and safety distances | Distances for guarding and sensing |
| ISO 13850, IEC 60204-1 | Emergency stop and electrical equipment of machines | Tool-side E-stop behavior, stop categories |
| ISO 14118 | Prevention of unexpected start-up | Energy isolation and restart behavior of tools |
| ISO 4414, ISO 4413 | Pneumatic and hydraulic fluid power safety | Pneumatic and hydraulic grippers and tools |
| ISO 9409-1 | Mechanical interface (flange) for manipulating industrial robots | Mounting interface of tools |
| ISO 11593 | Automatic end effector exchange systems (vocabulary and characteristics) | Tool changers |
| IEC 60825-1 | Laser product safety | Laser end-effectors |
| ANSI/A3 R15.06, CSA Z434 | North American adoptions of ISO 10218 | ISO 10218 was adopted as ANSI R15.06 in the United States and CSA Z434 in Canada, with updated versions planned to follow the new ISO edition. [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)[controleng](https://www.controleng.com/revised-industrial-robot-safety-standards-now-available/) |

Regional machinery law also applies. In the European Union, machinery is covered by the Machinery Directive 2006/42/EC, which is being replaced by Regulation (EU) 2023/1230 with an application date reported as January 2027. [Unverified: confirm dates and transitional arrangements.] How an end-effector is classified (interchangeable equipment, partly completed machinery, or part of the integrated machine) depends on the supplier's declaration and the regulation, so confirm with the notified body or legal counsel for your case.

(svg_diagram) The map below shows who provides what for a compliant end-effector.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 310" width="760" height="310" role="img" aria-label="Standards and Responsibility Map (svg_diagram)">
<title>Standards and Responsibility Map (svg_diagram)</title>
<rect x="0" y="0" width="760" height="310" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="24" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle">Standards and Responsibility Map (svg_diagram)</text>
<rect x="30" y="42" width="330" height="48" rx="6" fill="#e8eef9" stroke="#2f4f9d" />
<text x="195" y="62" font-family="sans-serif" font-size="12" text-anchor="middle">ISO 10218-1:2025</text>
<text x="195" y="79" font-family="sans-serif" font-size="10" text-anchor="middle">Robot requirements (manufacturer)</text>
<rect x="380" y="42" width="350" height="48" rx="6" fill="#e8f4ea" stroke="#2f7d3b" />
<text x="555" y="62" font-family="sans-serif" font-size="12" text-anchor="middle">ISO 10218-2:2025</text>
<text x="555" y="79" font-family="sans-serif" font-size="10" text-anchor="middle">Application and cell (integrator), incl. former ISO/TS 15066 content</text>
<rect x="30" y="120" width="210" height="56" rx="6" fill="#f9f1e0" stroke="#a87a1a" />
<text x="135" y="143" font-family="sans-serif" font-size="12" text-anchor="middle">End-effector supplier</text>
<text x="135" y="160" font-family="sans-serif" font-size="10" text-anchor="middle">designs and documents the tool</text>
<rect x="275" y="120" width="210" height="56" rx="6" fill="#f9e8e8" stroke="#9d2f2f" />
<text x="380" y="143" font-family="sans-serif" font-size="12" text-anchor="middle">System integrator</text>
<text x="380" y="160" font-family="sans-serif" font-size="10" text-anchor="middle">assesses and validates the application</text>
<rect x="520" y="120" width="210" height="56" rx="6" fill="#efe8f9" stroke="#6a2f9d" />
<text x="625" y="143" font-family="sans-serif" font-size="12" text-anchor="middle">End user</text>
<text x="625" y="160" font-family="sans-serif" font-size="10" text-anchor="middle">operates and maintains</text>
<line x1="240" y1="148" x2="273" y2="148" stroke="#333333" stroke-width="2" marker-end="url(#a4)" />
<line x1="485" y1="148" x2="518" y2="148" stroke="#333333" stroke-width="2" marker-end="url(#a4)" />
<text x="135" y="200" font-family="sans-serif" font-size="10" text-anchor="middle">Mass, centre of gravity, inertia</text>
<text x="135" y="214" font-family="sans-serif" font-size="10" text-anchor="middle">Forces, speeds, safe state</text>
<text x="135" y="228" font-family="sans-serif" font-size="10" text-anchor="middle">Edges, release means, safety data</text>
<text x="380" y="200" font-family="sans-serif" font-size="10" text-anchor="middle">Risk assessment of whole application</text>
<text x="380" y="214" font-family="sans-serif" font-size="10" text-anchor="middle">Mode selection and safety functions</text>
<text x="380" y="228" font-family="sans-serif" font-size="10" text-anchor="middle">Validation records, technical file</text>
<text x="625" y="200" font-family="sans-serif" font-size="10" text-anchor="middle">Inspection and maintenance cycles</text>
<text x="625" y="214" font-family="sans-serif" font-size="10" text-anchor="middle">Training and change control</text>
<text x="625" y="228" font-family="sans-serif" font-size="10" text-anchor="middle">Revalidation after tool change</text>
<text x="380" y="270" font-family="sans-serif" font-size="11" text-anchor="middle">A change in tooling, workpiece, or layout triggers a repeat of the risk assessment</text>
<text x="380" y="288" font-family="sans-serif" font-size="10" text-anchor="middle">Responsibilities overlap in practice and are defined by contract and regulation</text>
</svg>

### The Application-Level View: Why the Tool Is Part of the Assessment

A collaborative cell is risk-assessed as a single machine, including the robot, end-effector, workpiece, speed, and layout, and the assessment must be repeated whenever the tooling, part, or layout changes. One third-party revision guide summarizes the 2025 Part 2 position as requiring assessment of the robot application and robot cell, including workpiece size, geometry and hazards, program path and speed, and linked machinery, rather than the robot in isolation. [Unverified: this is a secondary summary, so confirm against the standard text.] [evsint](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)[safetics](https://en.doc.safetics.io/insight-10218-2/)

The earlier technical specification already expected this approach. Its clause 5.5, as described in a published review, required a risk assessment to identify and mitigate hazards associated with the workpiece, the end-effector or gripper, and any other peripherals attached to the robot. [sciencedirect](https://www.sciencedirect.com/science/article/pii/S0925753520302290)

Typical end-effector failure scenarios are mechanical failures that release parts or break tools. OSHA's technical manual lists parts release, gripper mechanism failure, and power tool failure, such as grinding wheels, deburring tools, power screwdrivers, and nut runners, among the mechanical failure hazards. [osha](https://www.osha.gov/otm/section-4-safety-hazards/chapter-4)

### Requirement Themes for End-Effectors

The list below organizes end-effector requirements into themes, drawing on the 2011-era ISO 10218 and ISO/TS 15066 framework and the 2025 revision. A third-party revision guide describes ISO 10218-2:2025 as adding a full end-effector subclause (clause 5.9) where the previous edition had only a brief mention, covering geometry and surfaces, manual release of clamped body parts with power removed, and end-effector exchange systems. [Unverified: confirm clause numbers and wording in the published standard. Clause numbering and exact requirements differ between editions.] [safetics](https://en.doc.safetics.io/insight-10218-2/)

#### 1. Hazard identification for tool, workpiece, and peripherals

Start with a hazard checklist covering at least:

| Hazard class | End-effector examples |
| --- | --- |
| Crushing, shearing, pinching | Gripper jaws closing on fingers, gaps between jaws and fixtures, tool changer coupling |
| Cutting, abrasion, puncture | Knives, burrs on workpieces, sharp fingertip corners, protruding fasteners |
| Impact | Moving tool striking a person, payload impact |
| Ejection and falling | Dropped or thrown workpiece, loss of vacuum, broken tool or abrasive wheel |
| Entanglement | Rotating tools, loose cables, hoses |
| Thermal | Hot nozzles, weld guns, heated tooling |
| Electrical | Tool power supplies, high-voltage processes, static discharge |
| Fluid power | Residual pressure, hose whip, release of stored energy |
| Radiation | Laser, UV curing, arc light |
| Substances and noise | Adhesives, coolants, dust, vacuum-generator noise |
| Ergonomic | Hand-guiding handle position, reach, weight handling |

Hazards come from the **workpiece** as well as the tool: sharp edges, hot parts, heavy parts, and fragile or hazardous materials count.

#### 2. Geometry and surfaces

For tools that people can contact in collaborative operation, the expectation is that sharp edges, corners, and protruding elements are avoided. In the guide mentioned above, the 2025 text calls for no sharp edges, with rounded edges or energy-absorbing materials where appropriate. Practical measures:

- Radiused edges and corners, smooth covers, and flush or recessed fasteners.
- Padding, bumpers, or compliant covers that increase contact area and reduce pressure.
- Cable and hose routing inside covers or along the tool body to prevent snagging.
- Eliminating exposed pinch points between tool parts, tool and robot arm, and tool and fixture, or sizing gaps according to minimum crush gaps (ISO 13854; for example about 25 mm for a finger and about 100 mm for a hand, to be confirmed in the current text).

#### 3. Gripping force, clamping, and release of trapped body parts

Grippers create **quasi-static contact** hazards, where a body part is clamped and cannot move away. The total clamping force is the gripper force plus any force the robot adds by pressing, and it should stay below the quasi-static limit for the body region that can be trapped:

$$F_{clamp} = F_{grip} + F_{robot} \le F_{qs,lim}$$

Design measures:

- Force-limited or force-controlled grippers and the ability to restrict gripping force and speed for collaborative use.
- Limited stroke or guarded entry so a hand cannot reach the clamp zone, or a gap large enough that the body part is not crushed.
- Force sensing or monitoring of gripper state.
- A way to **release a trapped body part manually even when power is removed**, which the revision guide above lists among the new end-effector requirements. Typical solutions are a manual release valve, mechanical release lever, or back-drivable mechanism, labeled and accessible.

#### 4. Behavior on loss of power, air, or vacuum

The tool must have a defined and safe state on emergency stop, protective stop, power loss, and loss of air or vacuum. One industry summary recommends designing for payload retention, such as fail-safe gripping and tool-loss detection. There is a design tension that the risk assessment must settle: [inmotion](https://www.inmotion.global/blog/iso-10218-2025-update/)

| Option | Benefit | Risk |
| --- | --- | --- |
| Gripper holds on power loss (spring-closed, self-locking, check valves) | Payload stays secure, preventing ejection or drop | A person's hand could remain clamped, so manual release is required |
| Gripper opens on power loss | Releases trapped body parts | Payload may drop, which is unacceptable for heavy or hazardous loads |
| Hold-up reservoir (vacuum or pressure) with monitored level | Time to reach a safe stop before release | Reservoir sizing and monitoring needed |

Other points: residual pneumatic or hydraulic pressure should be relieved or contained before maintenance (ISO 4414 and ISO 4413), stored spring energy must be considered, and rotating tools should have monitored run-down time so the robot does not allow access while the tool still spins.

#### 5. End-effector exchange systems

Tool changers must prevent hazardous states during and after exchange. The revision guide above reports that the 2025 text includes a requirement that exchange systems prevent incorrect combinations. Typical design features: [safetics](https://en.doc.safetics.io/insight-10218-2/)

- **Positive locking** with a mechanical lock that holds the tool on loss of air or power.
- **Lock-state sensing** so the robot cannot move with an unlocked tool.
- **Tool identification** (coded connector, RFID, or pin-coded interface) so the controller selects the matching payload data and safety configuration, and rejects a wrong or missing tool.
- **Safe state during exchange**: tool functions disabled, residual energy released, and no unintended release of a payload.
- **Interface compatibility** with the flange standard in use (ISO 9409-1) and with ISO 11593 characteristics where applicable.

#### 6. Payload and tool data

Collaborative functions depend on accurate **tool and payload data**: mass, center of gravity, and inertia. Stopping distance, collision detection, force estimation, hand-guiding behavior, and PFL speed limits all use these values. Wrong values can cause missed collisions and false stops. Requirements for the end-effector supplier follow: publish the data, and for tools with variable payloads provide a way to update the data in the safety configuration, preferably automatically and verified.

#### 7. Safety functions and performance level

Safety functions associated with the end-effector (for example monitored gripper force, safe tool power cut-off, safe tool state, tool presence detection, safe limited speed at the tool point) must achieve a suitable performance level. ISO 10218-2:2025 lists most safety functions of a robot application in an informative annex and assigns a performance level to each. Historically, robot safety functions have been specified to PL d with category 3 under ISO 13849-1, unless a risk assessment justifies something else. [Unverified: confirm the PL and category requirements per function in the current edition.] For tools this typically means dual-channel, monitored safety I/O, safety-rated sensors, and diagnostics. [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)

The 2025 revision also added cybersecurity requirements. Smart end-effectors with network connections, remote configuration, or firmware updates should be treated accordingly, with protected configuration of safety parameters and change control for tool firmware. [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)

#### 8. Collaborative operation limits that depend on the tool

Collaborative operation is performed in four classic modes: safety-rated monitored stop, hand guiding, speed and separation monitoring, and power and force limiting. The tool enters each in specific ways:

| Mode | Where the tool matters |
| --- | --- |
| Safety-rated monitored stop | Tool state at stop, stored energy, coast-down, payload retention |
| Hand guiding | Handle, enabling device and E-stop on or near the tool, tool mass and balance, no pinch at the operator's hand |
| Speed and separation monitoring | Tool reach and swept volume set the monitored hazard point, tool mass affects stopping distance, tool geometry affects sensor visibility |
| Power and force limiting | Contact area and pressure, effective mass, clamping force, workpiece hazards |

For power and force limiting, ISO 10218-2:2025 contains limit values to ensure that contact does not result in injury. The earlier technical specification set out a biomechanical body model with limits for force and pressure by body region, grouped into areas such as head, neck, trunk, arms, hands and fingers, and legs, with separate treatment of transient contact (a brief impact) and quasi-static contact (clamping). [Unverified: the original table's region count and specific numbers should be taken from the current standard.] [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)

A widely used model for transient contact treats the body region as mass $m_H$ with stiffness $k$ and the robot as effective mass $m_R$. With reduced mass $\mu = \left(\frac{1}{m_H}+\frac{1}{m_R}\right)^{-1}$, the maximum relative speed for a force limit $F_{lim}$ is

$$v_{rel,max} = \frac{F_{lim}}{\sqrt{k\,\mu}}$$

and the pressure is $p = F/A$ with contact area $A$. Both the force and the pressure limits must be met, and a small contact area (a sharp tool corner) can exceed the pressure limit even when the force is acceptable. The industry summary cited above gives the practical consequence: set the robot speed so the combined end-effector and part kinetic energy stays within the threshold for the body region at risk, then verify with force and pressure measurements using a calibrated instrument.

#### 9. Information for use and maintenance

The end-effector supplier and the integrator provide instructions covering safe use, limits, and upkeep. ISO 10218-2:2025 defines requirements for the information the manufacturer must provide to ensure safe operation, including required checks and inspection cycles. For end-effectors, include: [sick](https://www.sick.com/br/en/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

- Rated payload, mass, center of gravity, and inertia, plus maximum gripping force and speed.
- Safe state descriptions and manual release instructions, with labels at the tool.
- Maximum collaborative speed and conditions of validity (for example pad type, geometry, payload range).
- Inspection and replacement intervals for wear parts (pads, covers, springs, seals, tool changer locks).
- Cleaning, lubrication, and fluid power maintenance, and lockout and energy isolation steps.
- Residual risks and required personal protective equipment.

### Requirement-to-Evidence Map

| Requirement theme | Typical design measure | Verification evidence |
| --- | --- | --- |
| Surfaces and edges | Radii, covers, padding, flush fasteners | Design review, physical inspection, pressure measurement at worst-case contact points |
| Clamping force and trapping | Force limit, stroke limit, guards, manual release | Force measurement at maximum gripper setting, release test with power off |
| Power-loss behavior | Retention mechanism or hold-up reservoir, monitored state | Power, air, and vacuum loss tests at maximum payload |
| Tool exchange | Positive locking, lock sensing, tool ID | Wrong-tool and unlocked-tool tests, loss-of-air test |
| Payload data | Published data, automatic tool recognition | Comparison of configured and actual mass and center of gravity |
| Safety functions | Safety-rated I/O, diagnostics, tool-level PL | Calculation to ISO 13849-1 or IEC 62061, fault injection tests |
| Collaborative limits | Speed limits, force and pressure design | Measurements with calibrated devices at representative contact points and speeds |
| Information for use | Instructions, labels, inspection plan | Review against the risk assessment, user trials |
| Change control | Procedure for tool, payload, and program changes | Records of revalidation after every change |

### Worked Example: Checking a Gripper for a Power and Force Limiting Application

A cobot with a two-finger gripper is intended for operation with PFL, where a hand could be clamped. The check below compares total clamp force and contact pressure against illustrative limits, and computes a transient speed limit. The numbers are placeholders for the values the applicable standard gives for the body region at risk.

```python
import math

def clamp_check(F_grip, F_robot, F_lim, area_cm2, p_lim):
    total = F_grip + F_robot                  # quasi-static clamp force (N)
    margin = F_lim / total                    # >= 1.0 means within the limit
    pressure = total / area_cm2               # N/cm^2 on the pad
    ok = margin >= 1.0 and pressure <= p_lim
    return total, margin, pressure, ok

def v_limit(F_lim, k, m_h, m_r):
    mu = 1.0 / (1.0 / m_h + 1.0 / m_r)        # reduced mass (kg)
    return F_lim / math.sqrt(k * mu)          # m/s, transient contact

# Illustrative limits only: F_lim = 140 N, p_lim = 200 N/cm^2.
cases = {
    "A": dict(F_grip=60.0,  F_robot=50.0, area_cm2=3.0),
    "B": dict(F_grip=120.0, F_robot=50.0, area_cm2=0.8),
}
for name, c in cases.items():
    total, margin, p, ok = clamp_check(F_lim=140.0, p_lim=200.0, **c)
    print(f"{name}: clamp={total:.0f} N margin={margin:.2f} "
          f"pressure={p:.1f} N/cm^2 -> {'PASS' if ok else 'FAIL'}")

v = v_limit(F_lim=140.0, k=75000.0, m_h=0.6, m_r=4.0)
print(f"v_limit (m_R=4.0 kg): {v:.3f} m/s")
```

**Output**



```
A: clamp=110 N margin=1.27 pressure=36.7 N/cm^2 -> PASS
B: clamp=170 N margin=0.82 pressure=212.5 N/cm^2 -> FAIL
v_limit (m_R=4.0 kg): 0.708 m/s
```

Design A passes: a modest gripper force, robot pushing force limited, and a wide soft pad keep both force and pressure inside the illustrative limits. Design B fails on both counts, because the gripper force is too high and the pad is too small. Remedies are to cap the gripper force, enlarge or pad the contact surface, restrict hand access, or relocate the shared task so no body part can be trapped. In a real project the body region data come from the standard, tests are repeated at worst-case postures and speeds, and the measurement uncertainty of the instrument is considered.

### Compliance Workflow

```mermaid
flowchart TD
    A["Define application: task, tool, workpiece, layout, speeds"] --> B["Hazard identification: tool, workpiece, peripherals"]
    B --> C["Risk estimation per ISO 12100"]
    C --> D{"Hazard can be removed by tool design?"}
    D -- "Yes" --> E["Redesign: edges, force, mass, energy"]
    D -- "No" --> F["Select collaborative mode or guarding"]
    E --> G["Define safety functions and performance level"]
    F --> G
    G --> H["Tool data, tool ID, safe states, manual release"]
    H --> I["Verification: calculations and fault tests"]
    I --> J["Validation: force, pressure, stopping distance, sensing"]
    J --> K{"All limits met?"}
    K -- "No" --> E
    K -- "Yes" --> L["Technical file, information for use, labels"]
    L --> M["Operation with inspection cycles"]
    M --> N{"Tooling, part, program, or layout changed?"}
    N -- "Yes" --> B
    N -- "No" --> M
```

### Technical File Contents for an End-Effector in a Collaborative Application

- Description of the application, intended use, and foreseeable misuse.
- Hazard list and risk assessment records for tool, workpiece, and peripherals, with risk reduction measures.
- Tool data sheet: mass, center of gravity, inertia, forces, speeds, torques, energy sources, and temperatures.
- Drawings or CAD showing geometry, edge radii, covers, pinch points, and gaps.
- Safe state descriptions for E-stop, protective stop, and loss of power, air, and vacuum.
- Safety function specification and PL or SIL calculations with component data.
- Tool changer configuration, tool identification scheme, and incorrect-combination protections.
- Manual release procedure and test records.
- Measurement and validation reports: force, pressure, stopping distance and time, sensing coverage, and instrument calibration records.
- Software and parameter versions, safety configuration checksums, and cybersecurity measures.
- Instructions for use, labels, inspection and maintenance plan.
- Change log and revalidation records.

### Common Gaps and Pitfalls

| Gap | Consequence | Remedy |
| --- | --- | --- |
| Relying on the robot's built-in force limiting while ignoring a sharp or heavy tool | Edges, pinch points between part and fixtures, and carried-load energy are frequently the real hazards. | Include tool and workpiece contact in the assessment and measure at those points |
| Citing ISO/TS 15066:2016 alone | Out of date for new projects after the 2025 revision | Reference the current ISO 10218-1 and -2 editions, and map legacy designs on revalidation |
| Gripper forces chosen for process performance only | Clamping injury risk | Set force limits from body-region limits, add guards and release means |
| No manual release for clamped body parts | Prolonged entrapment on power loss | Provide a labeled mechanical release and test with power off |
| Payload data left at default | Wrong stopping distance and force detection | Verify tool and workpiece data, automate with tool identification |
| Tool changer accepts the wrong tool or unlocked state | Incorrect safety parameters or tool loss | Coding, lock sensing, interlocks, and tests |
| Padding or covers worn or removed | Hidden loss of protection | Inspection intervals, replacement criteria, and change control |
| Smart tool settings changeable without control | Safety parameters altered unnoticed | Access control, checksums, and cybersecurity measures |
| Validation done once | Changes invalidate the evidence | Define revalidation triggers (tool, speed, payload, program, layout) [evsint](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/) |

Standards details vary by edition, jurisdiction, and application, so confirm every requirement against the current published text and any applicable regional adoption before committing to a design.

**Conclusion**

The ISO 10218 series, with the former ISO/TS 15066 content now folded into the 2025 editions, treats the end-effector as a central part of the robot application rather than an accessory. The requirements run through hazard identification for tool and workpiece, surfaces and geometry, controlled and releasable clamping, safe behavior on loss of energy, controlled tool exchange, correct payload data, adequately rated safety functions, collaborative limits validated by measurement, and clear information for use with a revalidation discipline. Suppliers, integrators, and users each hold part of the evidence, and the application is only compliant when the whole chain is documented and kept current as tooling and tasks change.

**Related Topics**

- Risk Assessment Methodology for Robot Applications (ISO 12100)
- Body-Region Force and Pressure Limits and Measurement Devices
- Safe Gripper Design: Force Limiting, Retention, and Manual Release
- Tool Changers: Locking, Identification, and Exchange Safety
- Functional Safety Calculations for Tool Safety Functions
- Payload Identification and Tool Data Management
- Fluid Power Safety for Pneumatic and Hydraulic End-Effectors
- Cybersecurity for Smart End-Effectors and Safety Configuration
- Regional Compliance: EU Machinery Regulation, ANSI/A3 R15.06, CSA Z434
- Validation Test Planning and Revalidation Triggers