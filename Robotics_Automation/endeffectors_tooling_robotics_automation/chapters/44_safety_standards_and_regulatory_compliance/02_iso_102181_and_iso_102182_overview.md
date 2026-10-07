## ISO 10218-1 and ISO 10218-2 Overview


### Purpose and Scope

**ISO 10218** is the core international safety standard series for industrial robots. It is a **Type C (machine-specific) safety standard** under the ISO safety-standard hierarchy, so its requirements take precedence over general Type A and Type B standards where it covers the same subject. It is published in two parts with different audiences:

| Part | Subject | Primary audience |
| --- | --- | --- |
| ISO 10218-1 | Safety requirements for the **industrial robot** itself (manipulator and controller) | Robot manufacturers |
| ISO 10218-2 | Safety requirements for **industrial robot applications and robot cells** (robot plus end-effector, workpieces, safeguarding, peripheral equipment, layout) | System integrators (and, for use and maintenance information, end users) |

An **industrial robot** in this context follows the ISO 8373 definition: an automatically controlled, reprogrammable, multipurpose manipulator programmable in three or more axes, used in industrial automation. The series does not cover non-industrial service robots (for example personal-care robots, covered by ISO 13482) or automated guided vehicles and mobile platforms (covered by ISO 3691-4 and related standards). Mobile manipulators combine several standards, and the applicable set depends on the configuration.

**Key Points**

- Part 1 treats the robot as a product; Part 2 treats the robot **as part of an application**. Hazards from the end-effector, workpiece, process, and cell layout are therefore primarily Part 2 concerns.
- Compliance with ISO 10218 does not replace a **risk assessment** of the specific application. Both parts require one, following the ISO 12100 method.
- The standards are normative references for CE marking in the EU (when cited as harmonized) and are adopted nationally elsewhere, for example as ANSI/A3 R15.06 in the United States.
- Clause numbers, class names, and numerical values change between editions. Always verify against the current published text before relying on any detail in this reference.

(svg_diagram) Safety standards hierarchy and responsibility split

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="sans-serif" font-size="13">
<title>(svg_diagram) ISO 10218 position in the safety standards hierarchy</title>
<rect x="10" y="10" width="760" height="340" fill="#fafafa" stroke="#999" />
<text x="20" y="32" font-weight="bold">(svg_diagram) ISO 10218 in the safety standards hierarchy</text>
<rect x="30" y="50" width="220" height="70" fill="#dbeafe" stroke="#1d4ed8" />
<text x="42" y="74" font-weight="bold">Type A (basic)</text>
<text x="42" y="94">ISO 12100: risk assessment</text>
<text x="42" y="110">and risk reduction principles</text>
<rect x="30" y="140" width="220" height="100" fill="#dcfce7" stroke="#15803d" />
<text x="42" y="164" font-weight="bold">Type B (generic)</text>
<text x="42" y="184">ISO 13849-1 / IEC 62061: control</text>
<text x="42" y="200">ISO 13850: emergency stop</text>
<text x="42" y="216">ISO 13855 / 13857: distances</text>
<text x="42" y="232">IEC 60204-1: electrical</text>
<rect x="30" y="260" width="220" height="70" fill="#fef9c3" stroke="#a16207" />
<text x="42" y="284" font-weight="bold">Type C (machine-specific)</text>
<text x="42" y="304">ISO 10218-1 and ISO 10218-2</text>
<line x1="250" y1="85" x2="330" y2="85" stroke="#000" stroke-width="2" />
<line x1="250" y1="190" x2="330" y2="190" stroke="#000" stroke-width="2" />
<line x1="250" y1="295" x2="330" y2="295" stroke="#000" stroke-width="2" />
<rect x="330" y="50" width="420" height="80" fill="#fce7f3" stroke="#be185d" />
<text x="342" y="74" font-weight="bold">ISO 10218-1: Robot (manufacturer)</text>
<text x="342" y="94">Design, stop functions, modes, speed limits,</text>
<text x="342" y="110">safety-related control performance, marking</text>
<rect x="330" y="150" width="420" height="90" fill="#ede9fe" stroke="#6d28d9" />
<text x="342" y="174" font-weight="bold">ISO 10218-2: Application and cell (integrator)</text>
<text x="342" y="194">Risk assessment, safeguarding, end-effector hazards,</text>
<text x="342" y="210">collaborative operation, validation, information for use</text>
<rect x="330" y="260" width="420" height="70" fill="#e0f2fe" stroke="#0369a1" />
<text x="342" y="284" font-weight="bold">End user</text>
<text x="342" y="304">Operation, training, maintenance, change management</text>
</svg>

### Edition History and Status

The 2011 editions of both parts governed industrial robot safety for more than a decade. A major revision of both parts was published in early 2025.

- The updated ISO 10218-1:2025 and ISO 10218-2:2025 are reported to have come into force on April 1, 2025. Other sources describe the publication as February 2025, so the publication date and any effective or transition date should be confirmed in the ISO catalog and in national adoption notices. [wideautomation](https://www.wideautomation.com/en/robotic-safety-what-changes-with-the-new-iso-102182025-standards/)
- The 2025 Part 1 title is *Robotics — Safety requirements — Part 1: Industrial robots*, and Part 2 covers industrial robot applications and robot cells.
- The United States adopted both parts nationally as ANSI/A3 R15.06-2025 (Parts 1 and 2). [inmotion](https://www.inmotion.global/resources/cobot-safety/collaborative-robot-safety-standards/)

**Main changes in the 2025 revision**

| Change | Effect |
| --- | --- |
| Collaborative-robot content that formerly lived in ISO/TS 15066 was incorporated into the series, mostly into Part 2, because collaboration is a property of the application rather than of the robot alone. | Collaborative operation is now specified inside the ISO 10218 series. |
| The functional safety requirements were clarified, and robots are classified into Class I and Class II for the purpose of those requirements. | Control-reliability expectations depend on the robot's hazard potential. |
| Cybersecurity requirements were added, limited to what affects industrial robot safety. | Safety functions must be protected from security-related corruption or manipulation. |
| Guidance on manual load/unload procedures and end-effectors was added, merging content from ISO/TR 20218-1 and ISO/TR 20218-2. | End-effector and tooling safety is now part of the normative series. |
| Part 2 emphasizes the "robot application" instead of the "robot system," which includes the workpieces, task program, and supporting machinery. | The scope of the risk assessment is explicitly the whole application. [Robotics — Safety requirements — Part 1: Industrial robots +4](https://webstore.ansi.org/preview-pages/ISO/preview_ISO+10218-1-2025.pdf) |

Whether ISO/TS 15066:2016 has been formally withdrawn is reported inconsistently by secondary sources [Unverified]. Check the ISO catalog status for the specification before citing it.

### ISO 10218-1: The Robot

Part 1 specifies design and construction requirements so that the robot can be integrated safely. Its major content areas are:

| Area | Typical content |
| --- | --- |
| Hazard identification | Mechanical, electrical, thermal, noise, vibration, radiation, material, ergonomic, and control-system hazards |
| Safety-related control system | Performance requirements for safety functions, expressed through ISO 13849-1 Performance Level or IEC 62061/IEC 61508 SIL |
| Robot classification | Class I robots are very weak robots that are assessed as not posing a significant hazard and carry reduced control requirements (usually PL b); Class II robots are subject to the higher, usual requirements. |
| Operating modes | Automatic mode, manual (teach) modes with reduced speed, and mode selection with protection against unauthorized change |
| Safety functions | Emergency stop, protective stop, enabling device, speed limiting, axis limiting, safety-rated monitored stop, collaborative-operation functions |
| Power and energy | Behavior on power loss, stored-energy release, brake behavior, brake release for freeing trapped persons |
| Interfaces | Safety I/O for external safeguards, tool-flange signals, mechanical interface |
| Verification and validation | Tests that demonstrate each safety function at the claimed performance |
| Information for use | Marking, instruction handbook, stopping data, residual risk [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2) |

#### Typical Robot Safety Functions

| Function | Behavior | Notes |
| --- | --- | --- |
| Emergency stop | Stops all motion and removes hazardous energy | Initiated by a manual device per ISO 13850; stop category 0 or 1 per IEC 60204-1 |
| Protective stop | Stops motion when a safeguard is triggered; automatic restart conditions are defined | Stop category 1 or 2 is common; category 2 keeps drive power active |
| Enabling device | Three-position device that permits motion only in the middle position during manual operation | Releasing or squeezing hard stops motion |
| Speed limiting | Limits TCP and flange speed in manual or collaborative operation | In the 2011 edition, manual reduced-speed mode limited the TCP to 250 mm/s; mode names and limits in the 2025 edition should be verified |
| Axis and space limiting | Restricts the robot to a defined working envelope using mechanical stops or safety-rated software limits | Reduces the area to be safeguarded |
| Safety-rated monitored stop | Robot stands still, power maintained, motion monitored | Used when an operator enters a collaborative workspace |

**Stop categories** (IEC 60204-1): category 0 is uncontrolled stop by immediate power removal; category 1 is controlled stop with power removed when stopped; category 2 is controlled stop with power maintained.

#### Control Reliability Baseline

Under the 2011 edition, safety-related control functions needed to meet **PL d with Category 3** (or SIL 2 with hardware fault tolerance of 1) unless a risk assessment justified otherwise. Category 3 means a single fault does not cause loss of the safety function, and the single fault is detected where reasonably practicable. The 2025 classification reportedly differentiates this baseline by robot class [Inference: Class II retaining the PL d, Category 3 baseline; verify against the current text].

ISO 13849-1 Performance Levels correspond to average probability of dangerous failure per hour (PFH):

| PL | PFH (per hour) |
| --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ |
| b | $\ge 3\times10^{-6}$ to $< 10^{-5}$ |
| c | $\ge 10^{-6}$ to $< 3\times10^{-6}$ |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ |

### ISO 10218-2: The Application and Cell

Part 2 is the document an integrator uses to design, validate, and hand over a robot cell. It requires that the integrator perform a risk assessment of the complete application and select risk-reduction measures in the order of the **three-step method**:

1. Inherently safe design (eliminate or reduce hazards at the source).
2. Safeguarding and complementary protective measures (guards, protective devices, safe stops).
3. Information for use (warnings, procedures, training).

#### Key Content Areas

| Area | Typical content |
| --- | --- |
| Risk assessment | Task and hazard identification for all life phases: installation, commissioning, programming, production, setup, cleaning, maintenance, fault recovery, decommissioning |
| Cell layout | Restricted space, safeguarded space, clearances, safe access, emergency egress, trapping points |
| Safeguarding | Fixed guards, interlocking guards (ISO 14119), electro-sensitive protective equipment such as light curtains and laser scanners (IEC 61496), pressure-sensitive mats, two-hand controls |
| Safety distances | Reach and approach calculations (ISO 13857, ISO 13855) |
| Safety-related control | Integration of robot safety functions with cell safety devices, muting, reset, restart logic, interlocks between robot, end-effector, and peripheral equipment |
| End-effectors and tooling | Hazards from gripping, process tools, power loss, tool change, and workpiece release |
| Collaborative operation | Requirements for each type of collaborative operation, including contact limits and protective separation |
| Manual load/unload | Safety measures for stations where operators load or unload workpieces |
| Cybersecurity | Protection of safety-related functions and parameters from tampering |
| Verification and validation | Functional tests, measurements, and documentation |
| Information for use | Operation, setup, maintenance, residual risks, and training requirements |

#### Collaborative Operation

When a robot and a person share a workspace, Part 2 requires that the type of collaboration, the safety functions that implement it, and the contact or separation limits all be derived from the application risk assessment.

The collaboration types reported for the revised standard include hand-guided control, speed and separation monitoring, and power and force limiting. The 2011 edition also named **safety-rated monitored stop** as a collaborative operation, and the terminology of the 2025 edition may rename or regroup these [Unverified]. Confirm the exact names in the current text. [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)

| Type | Principle | Typical safety measures |
| --- | --- | --- |
| Safety-rated monitored stop | Robot stops when a person enters the shared zone; operator works while robot is standing still | Laser scanner or light curtain, safe stop monitoring |
| Hand guiding | Operator moves the robot by hand | Enabling device, hand-guiding device near the tool, speed limit, safe stop |
| Speed and separation monitoring (SSM) | Robot slows or stops as the separation distance to a person shrinks | Safety-rated person detection, safe speed monitoring, protective separation distance calculation |
| Power and force limiting (PFL) | Contact between robot and person is allowed but force, pressure, and energy are limited to values that avoid injury | Inherently limited robot design or safety-rated force/torque and speed monitoring, rounded tooling, contact force measurement |

#### Power and Force Limiting: Speed Limit Model

The ISO/TS 15066 model, now carried into the ISO 10218 series in some form, estimates the maximum relative speed for a transient contact. The reduced mass of the two-body system is:

$$\mu = \left(\frac{1}{m_H} + \frac{1}{M + m_L}\right)^{-1}$$

where $m_H$ is the effective mass of the human body region, $M$ is the effective mass of the robot, and $m_L$ is the mass of the tool plus workpiece. The maximum permissible relative speed for a body region with force limit $F_{max}$ and effective spring constant $k$ is:

$$v_{rel,max} = \frac{F_{max}}{\sqrt{k\,\mu}}$$

The body-region force, pressure, and stiffness values come from the standard's biomechanical tables and must be taken from the current edition. The tool is part of $m_L$, so a heavier gripper reduces the permissible speed and a sharp or small-contact-area gripper may fail the pressure limit regardless of speed.

#### Speed and Separation Monitoring: Protective Separation Distance

The protective separation distance combines operator motion, robot motion, stopping behavior, and uncertainty:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

where $S_h$ is the distance the person travels during the reaction and stopping time, $S_r$ is the robot travel during the system reaction time, $S_s$ is the robot stopping distance, $C$ is the intrusion distance, $Z_d$ is the position uncertainty of the person-detection system, and $Z_r$ is the robot position uncertainty. The person's travel is commonly modeled as $S_h = K\,(T_r + T_s)$ with $K$ equal to an assumed approach speed (1.6 m/s is the value traditionally used; confirm the value in the current standard).

#### Example: Calculating PFL and SSM Values

The numerical inputs below are **illustrative only** and are not values taken from the standard.

```python
from math import sqrt

def reduced_mass(m_h, m_robot_eff, m_tool_load):
    """Two-body reduced mass (kg) for the contact model."""
    return 1.0 / (1.0 / m_h + 1.0 / (m_robot_eff + m_tool_load))

def pfl_max_speed(f_max, k, mu):
    """Maximum relative speed (m/s) for a force limit f_max (N) and stiffness k (N/m)."""
    return f_max / sqrt(k * mu)

def ssm_protective_distance(k_h, t_r, t_s, v_r, s_s, c, z_d, z_r):
    """Protective separation distance (m)."""
    s_h = k_h * (t_r + t_s)   # person travel
    s_r = v_r * t_r           # robot travel during reaction time
    return s_h + s_r + s_s + c + z_d + z_r

# Illustrative inputs (NOT normative values)
mu = reduced_mass(m_h=2.0, m_robot_eff=20.0, m_tool_load=5.0)
v_max = pfl_max_speed(f_max=140.0, k=75_000.0, mu=mu)
print(f"mu = {mu:.3f} kg, v_max = {v_max:.3f} m/s")

sp = ssm_protective_distance(k_h=1.6, t_r=0.1, t_s=0.25, v_r=0.5,
                             s_s=0.12, c=0.10, z_d=0.05, z_r=0.01)
print(f"Sp = {sp:.2f} m")
```

**Output**



```
mu = 1.852 kg, v_max = 0.376 m/s
Sp = 0.89 m
```

These calculations are simplified. A real validation uses the standard's body-region data, separate transient and quasi-static limits, worst-case contact scenarios, and measured stopping behavior, and the results must be confirmed by measurement on the installed application.

### End-Effector and Tooling Implications

The end-effector is the part of the robot application that actually contacts workpieces and, in collaborative applications, may contact people. It is typically supplied separately from the robot, and the robot manufacturer cannot assess hazards of a tool it has not seen. For this reason, tool safety is an **integrator and tool-supplier responsibility within the Part 2 risk assessment**, and the 2025 edition now carries end-effector guidance that previously lived in a separate technical report.

| Hazard | Cause | Typical risk-reduction measure |
| --- | --- | --- |
| Workpiece drop or ejection | Loss of air, vacuum, or electrical power; command error | Self-locking or spring-loaded grippers, check valves and vacuum reservoirs, mechanical retention, power-loss behavior verified by test |
| Crushing or pinching at the gripper | Closing jaws, fingers, or suction pads on a hand | Limited grip force and speed, finger guards, larger contact surfaces, force monitoring, safeguarded zone |
| Cutting, piercing, or abrasion | Sharp tool edges, pins, nozzles | Rounded or covered edges, retractable tools, shrouds, removal of sharp features |
| Unintended tool release at the changer | Loss of locking air or power, command error | Positive mechanical locking, lock-state monitoring with safety-rated inputs, interlock between tool power and lock state |
| Unexpected tool activation | Residual signals or energy during changeover | Safe de-energization of tool power and pneumatics, stored-energy dissipation |
| Process hazards | Welding arc, laser, cutting, dispensing, heat, noise, fumes, radiation | Process-specific enclosures, shields, extraction, and interlocks, applying the relevant process standards |
| Effect on collaborative limits | Tool mass, geometry, and contact area change contact force and pressure | Include tool mass and geometry in the speed and force calculation and in contact measurements |
| Cable and hose snagging | Dress-pack routing at tool | Routing and strain relief, safe rating of connections |
| Loss of safety communication | Faults on the network that carries tool safety signals | Use safety-rated I/O or black-channel safety protocols (protocols such as FSoE, PROFIsafe, CIP Safety, or IO-Link Safety, which wrap safety data with CRCs, counters, and time-outs so a standard network can carry it) |

**Practical rules of thumb**

- Treat the tool, tool changer, and workpiece as part of the robot for stopping-distance and effective-mass calculations.
- Define and test the **safe state** of every tool function on loss of power, loss of air, emergency stop, and communication loss.
- If a safety function depends on tool sensors (for example gripper-closed or lock-engaged), those sensors and their wiring become part of the safety-related control system and need the same Performance Level treatment as the rest of that function.
- Re-run the risk assessment and re-validate whenever the tool, payload, speed, or workpiece changes, because collaborative limits depend on them.

### Safety Function Performance and Documentation

Both parts expect that each safety function is specified, designed, verified, and validated, and that the evidence is documented.

| Step | Output |
| --- | --- |
| Specify | Safety requirements specification: function, trigger, safe state, required response time, required PL or SIL |
| Design | Architecture and component selection with category, diagnostic coverage, MTTFd, and common-cause failure measures (ISO 13849-1) |
| Verify | Calculation or analysis showing the achieved PL meets the required PL |
| Validate | Functional tests on the installed system, including fault insertion where practicable |
| Document | Technical file: risk assessment, drawings, schematics, calculations, test reports, instructions |

### Regulatory Context

| Region | Mechanism | Notes |
| --- | --- | --- |
| European Union | Machinery Directive 2006/42/EC, replaced by Machinery Regulation (EU) 2023/1230 | The regulation applies from 20 January 2027; presumption of conformity depends on standards being cited as harmonized, so check the current list of harmonized standards [Unverified for the 2025 editions] |
| United States | ANSI/A3 R15.06 (national adoption of ISO 10218) | OSHA does not mandate R15.06 but references it as industry consensus; the General Duty Clause and machine guarding rules still apply |
| Canada | CSA Z434 | Aligned with ISO 10218 |
| Other regions | National adoptions of ISO 10218 | Verify local legal status |

Legal requirements are jurisdiction specific, and this reference does not constitute legal or compliance advice.

### Compliance Workflow

```mermaid
flowchart TD
    A["Define robot application: robot, end-effector, workpieces, tasks, users"] --> B["Identify hazards across all life phases"]
    B --> C["Estimate and evaluate risk"]
    C --> D{"Risk acceptable?"}
    D -- "No" --> E["Apply risk reduction: design, safeguarding, information for use"]
    E --> B
    D -- "Yes" --> F["Specify safety functions with required PL or SIL"]
    F --> G["Design and verify safety-related control system"]
    G --> H["Validate on installed cell: stops, safeguards, collaborative limits"]
    H --> I["Compile technical file and information for use"]
    I --> J["Declaration of conformity or national equivalent"]
    J --> K["Operate, maintain, manage changes and re-assess"]
    K --> B
```

### Responsibility Matrix

| Activity | Robot manufacturer | End-effector supplier | System integrator | End user |
| --- | --- | --- | --- | --- |
| Robot design and safety functions | Primary | - | Uses as specified | - |
| Tool design and tool-level hazards | - | Primary | Verifies in application | - |
| Application risk assessment | Provides data | Provides data | Primary | Contributes use information |
| Safeguarding and cell layout | - | - | Primary | - |
| Validation of the installed cell | - | - | Primary | Participates |
| Operation, training, maintenance | Supplies manuals | Supplies manuals | Supplies cell documentation | Primary |
| Change management after handover | - | - | Advises | Primary |

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Assessing the robot alone and ignoring the tool or workpiece | Underestimated contact force, trapping, and ejection hazards |
| Relying on a "collaborative robot" label | Collaboration is a property of the application, so a collaborative robot with a sharp or heavy tool may not be safe in a shared workspace |
| Using fixed 2011-era references and values | Outdated clause references, class names, or limits |
| Treating tool sensors as non-safety signals | Safety function silently depends on components without adequate PL |
| Not re-validating after a payload, speed, or tool change | Stopping distance and contact limits no longer hold |
| Ignoring cybersecurity of safety parameters | Safety settings can be altered without detection |
| No documented evidence of validation | Cannot demonstrate conformity |

### Conclusion

ISO 10218-1 and ISO 10218-2 split industrial robot safety between the robot as a product and the robot as part of an application. The 2025 revision strengthens the application view by consolidating collaborative-operation requirements, clarifying functional safety with robot classes, adding cybersecurity, and bringing end-effector and manual load/unload guidance into the series. For end-effectors and tooling, the practical consequence is that the tool is inside the safety boundary of the application: its mass, geometry, power-loss behavior, changer locking, and safety signals must all be treated within the integrator's risk assessment and validated on the installed system. All details here should be checked against the current published standards and the applicable national or regional legal framework before use.

### Related Topics

- ISO 12100 risk assessment and risk reduction method
- ISO 13849-1 and IEC 62061 safety-related control system design
- ISO 13855 and ISO 13857 safety distances
- ISO/TR 20218-1 end-effector safety guidance
- ISO 9409-1 mechanical interfaces and ISO 11593 automatic end-effector exchange systems
- Collaborative operation validation and contact force measurement
- Safeguarding devices: light curtains, laser scanners, interlocks (IEC 61496, ISO 14119)
- Machinery Regulation (EU) 2023/1230 and CE marking process
- ANSI/A3 R15.06 and R15.08 (industrial mobile robots)
- Robot cybersecurity for safety functions (IEC 62443)