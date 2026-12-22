## ISO 4414 Pneumatic Safety Requirements


### Introduction and Scope

ISO 4414 is the international standard that sets general safety rules for pneumatic (compressed-air) systems and their components. For end effectors it applies to everything that moves, holds, or releases a workpiece with compressed air or vacuum:

- parallel and angular grippers
- vacuum ejector systems and suction cups
- pneumatic tool changers
- clamps and small slides
- blow-off nozzles
- valve manifolds mounted on or near the tool

This reference summarizes the intent and typical requirements of the standard and shows how to apply them to robotic tooling. It is **not a substitute for the licensed standard text**. Clause numbers, exact wording, and national modifications should be checked in the edition that applies to your project. Numeric values below are illustrative unless attributed to a datasheet or regulation, and actual behavior varies with product, installation, and operating conditions.

### Edition Status and Applicability

ISO 4414:2010 is the third edition, was last reviewed and confirmed in 2021, and therefore remains the current version. Earlier editions appeared in 1982 and 1998, and the standard is maintained by ISO/TC 131, Subcommittee SC 9. The standard is also published as EN ISO 4414:2010 and, with national modifications, in other countries (for example, as an Australian modified adoption). [iso](https://www.iso.org/standard/44790.html)[umbrex](https://umbrex.com/resources/frameworks/manufacturing-industrial-equipment-frameworks/iso-4414-pneumatic-system-safety/)

The standard covers pneumatic fluid power systems and components used on machinery as defined by ISO 12100, addresses all significant hazards associated with those systems, and gives principles for avoiding them during intended use. [moic](https://bsmd.moic.gov.bh/store/standards/iso:pub:std:IS:44790/ISO%204414:2010?lang=ar)

Practical implications:

- It applies to the **design, construction, and modification** of pneumatic systems, so retrofitting a new gripper or valve bank onto an existing robot cell triggers its relevance.
- It is a **machinery safety** standard, not a performance or test-method standard. Component flow ratings (for example, ISO 6358) and reliability testing (ISO 19973 series) are covered by separate documents.
- It is the pneumatic counterpart of ISO 4413, the equivalent standard for hydraulic fluid power.
- The standard defines requirements at the system level (the integrator's responsibility) and at the component level (the manufacturer's responsibility), so both parties have obligations.

### Related Standards and Regulatory Context

ISO 4414 does not stand alone. It works together with machine-level and robot-level safety standards.

| Document | Role relative to pneumatic end effectors |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction method that ISO 4414 builds on |
| ISO 13849-1 and ISO 13849-2 | Design and validation of safety-related control parts, including pneumatic valves, performance levels, and well-tried principles |
| ISO 14118 | Prevention of unexpected start-up |
| ISO 13850 | Emergency stop function |
| ISO 14119 and ISO 14120 | Interlocking devices and guards |
| ISO 13857 and ISO 13854 | Safety distances and minimum gaps to avoid crushing |
| ISO 10218-1 and ISO 10218-2 | Industrial robot and robot-system safety, including end-effector requirements (check the current edition, as new editions were published recently [Unverified]) |
| ISO/TS 15066 | Collaborative robot guidance on contact force and pressure limits (content may now be partly absorbed into the newer ISO 10218 editions [Unverified]) |
| IEC 60204-1 | Electrical equipment of machines, relevant to solenoid valve and sensor wiring |
| ISO 1219-1 and ISO 1219-2 | Fluid power graphical symbols and circuit diagrams |
| ISO 8573-1 | Compressed air purity classes |
| ISO 5598 | Fluid power vocabulary |
| ISO 6358 | Flow-rate characteristics (sonic conductance and critical pressure ratio) |
| ISO 19973 series | Reliability assessment of pneumatic components, source of B10d values |
| EU Machinery Directive 2006/42/EC | Legal basis in the EU, with ISO 4414 (as EN ISO 4414) as a harmonized standard |
| EU Machinery Regulation 2023/1230 | Replaces the Directive, with application expected from January 2027 [Unverified; confirm current status and transitional rules] |
| EU Pressure Equipment Directive 2014/68/EU and Simple Pressure Vessels Directive 2014/29/EU | Possible relevance to receivers and accumulators, depending on volume and pressure |
| OSHA 29 CFR 1910.147 | US control of hazardous energy (lockout/tagout), which includes stored pneumatic energy |
| OSHA 29 CFR 1910.242(b) | US limits on compressed air used for cleaning |
| ANSI/RIA R15.06 and CSA Z434 | North American robot safety standards adopting or aligned with ISO 10218 |

Regulatory status changes over time, so confirm current legal requirements and harmonization with your local authority or notified body.

### Structure of the Standard

The standard follows the usual ISO safety-standard layout. [Unverified: sub-clause numbering differs in national adoptions, so confirm in your licensed copy.]

| Clause | Content | Relevance to end-effector design |
| --- | --- | --- |
| 1 Scope | Machinery covered, hazards addressed | Confirms applicability to tooling |
| 2 Normative references | Required related documents | Defines the standards set you must also read |
| 3 Terms and definitions | Vocabulary | Common language for specifications |
| 4 List of significant hazards | Pneumatic-specific hazard list | Starting point for the risk assessment |
| 5 General rules and safety requirements | Design, component, and installation requirements | Core of the standard |
| 6 Verification of safety requirements and acceptance testing | Proof that requirements are met | Commissioning and validation plan |
| 7 Information for use | Documentation, maintenance data, marking | Manuals, labels, circuit diagrams |
| 8 Identification statement | Wording for claiming conformity | Declaring "ISO 4414" in documentation |
| Annexes | Supporting informative material, including checklist-style content for specifying system and component requirements such as air characteristics and site conditions | Useful as a design-review checklist |

Within the general rules clause, the topics include:

- basic design and specification requirements and component selection
- additional requirements for specific conditions
- air preparation (filtration, lubrication, drying, shielding of preparation components)
- piping and fluid passages
- receivers and surge tanks

### Hazard Identification for Pneumatic End Effectors

The standard asks designers to identify hazards, estimate risk, and reduce it. The table maps typical pneumatic hazards to the end-effector context.

| Hazard | End-effector example | Typical mitigation |
| --- | --- | --- |
| Unexpected movement on pressurization | Gripper jaws close when air is restored after maintenance | Soft-start valve with controlled pressure rise, defined valve start positions |
| Loss of grip force on air or power failure | Workpiece dropped from gripper or vacuum cup | Spring-assisted or self-locking grippers, vacuum check valves, local reservoir |
| Crushing and pinching | Finger-jaw closure on an operator's hand | Force limiting, guarding, safety distances, reduced pressure, speed control |
| Release of stored energy during maintenance | Residual pressure in tool-mounted accumulator or tubing | Isolation valve with exhaust, pressure indication, lockout procedure |
| Hose whip and fitting ejection | Tube separates from a push-in fitting on the robot arm | Correct tube and fitting selection, restraint, routing with strain relief |
| Overpressure | Regulator failure sends full supply to a low-rated gripper | Relief valve or pressure-limiting device, components rated above the maximum possible pressure |
| High-velocity exhaust or blow-off jet | Eye injury from blow-off nozzle | Compliant nozzles, deflectors, exhaust direction, shielding |
| Noise | Unsilenced valve exhaust at the operator position | Silencers, pulsed blow-off, source reduction |
| Hazardous fluids and contaminants | Oil mist or condensate in exhaust | Air preparation, filtration, ducted exhaust |
| Component failure in a safety function | Stuck valve spool fails to release a load | Redundancy, monitoring, well-tried components, validated performance level |
| Ejected parts | Fractured bowl on a local filter-regulator | Bowl guards, impact-resistant materials, mounting away from personnel |
| Unintended motion from trapped pressure | Closed-center valve traps pressure that later drifts | Choice of valve center position, exhaust provisions |
| Slips, trips, and ergonomics | Tubing hazards, awkward adjustment points | Tidy routing, accessible and lockable adjustments |

### Risk Reduction Framework

ISO 4414 relies on the three-step risk reduction method from ISO 12100. For pneumatic end effectors, the steps can be illustrated as follows.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-labelledby="rr-title">
<title id="rr-title">Three-Step Risk Reduction for Pneumatic End Effectors (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Three-Step Risk Reduction for Pneumatic End Effectors (svg_diagram)</text>
<rect x="20" y="50" width="230" height="40" fill="#bbf7d0" stroke="#166534" />
<text x="135" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Step 1: Inherently safe design</text>
<rect x="20" y="90" width="230" height="200" fill="#f0fdf4" stroke="#166534" />
<text x="30" y="115" font-family="Arial, sans-serif" font-size="12" fill="#111111">Lower regulated pressure</text>
<text x="30" y="137" font-family="Arial, sans-serif" font-size="12" fill="#111111">Smaller bore and force limits</text>
<text x="30" y="159" font-family="Arial, sans-serif" font-size="12" fill="#111111">Spring-retained grip on air loss</text>
<text x="30" y="181" font-family="Arial, sans-serif" font-size="12" fill="#111111">Soft-start pressurization</text>
<text x="30" y="203" font-family="Arial, sans-serif" font-size="12" fill="#111111">Valve defined state on power loss</text>
<text x="30" y="225" font-family="Arial, sans-serif" font-size="12" fill="#111111">Rounded jaws, no shear points</text>
<text x="30" y="247" font-family="Arial, sans-serif" font-size="12" fill="#111111">Exhaust directed away from people</text>
<rect x="265" y="50" width="230" height="40" fill="#fde68a" stroke="#92400e" />
<text x="380" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Step 2: Safeguarding</text>
<rect x="265" y="90" width="230" height="200" fill="#fffbeb" stroke="#92400e" />
<text x="275" y="115" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fixed and interlocked guards</text>
<text x="275" y="137" font-family="Arial, sans-serif" font-size="12" fill="#111111">Isolation valve with exhaust</text>
<text x="275" y="159" font-family="Arial, sans-serif" font-size="12" fill="#111111">Monitored safety valves (PL)</text>
<text x="275" y="181" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pressure relief and limiting</text>
<text x="275" y="203" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hose restraint and bowl guards</text>
<text x="275" y="225" font-family="Arial, sans-serif" font-size="12" fill="#111111">Grip and vacuum sensing</text>
<text x="275" y="247" font-family="Arial, sans-serif" font-size="12" fill="#111111">Emergency stop integration</text>
<rect x="510" y="50" width="230" height="40" fill="#bfdbfe" stroke="#1e40af" />
<text x="625" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Step 3: Information for use</text>
<rect x="510" y="90" width="230" height="200" fill="#eff6ff" stroke="#1e40af" />
<text x="520" y="115" font-family="Arial, sans-serif" font-size="12" fill="#111111">Circuit diagram (ISO 1219)</text>
<text x="520" y="137" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pressure and speed settings</text>
<text x="520" y="159" font-family="Arial, sans-serif" font-size="12" fill="#111111">Warning labels and markings</text>
<text x="520" y="181" font-family="Arial, sans-serif" font-size="12" fill="#111111">Lockout and venting procedure</text>
<text x="520" y="203" font-family="Arial, sans-serif" font-size="12" fill="#111111">Maintenance intervals</text>
<text x="520" y="225" font-family="Arial, sans-serif" font-size="12" fill="#111111">Training and residual risk notes</text>
<text x="520" y="247" font-family="Arial, sans-serif" font-size="12" fill="#111111">Component identification</text>
<text x="380" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Apply in order: design out the hazard first, then guard, then inform. Information alone is the weakest measure.</text>
</svg>

### Core Safety Requirements

#### Component Selection and Rated Limits

- Select components for the **intended use, maximum pressure, temperature range, medium, and environment** stated by the manufacturer.
- Every pressure-containing element must be rated for the **maximum pressure that can occur in its section of the circuit**, including the effects of regulator failure and pressure intensification (see the exhaust back-pressure note under the energy section below).
- Use components within their rated **cycle life** and stated operating limits. Push-in fittings, flexible tubing, and swivel joints on a robot arm experience flexing, vibration, and abrasion that datasheet bench tests may not reproduce.
- Verify that materials are compatible with the process (cleaning agents, coolants, welding spatter) and with the air quality supplied.

#### Pressure Limitation and Regulation

- The design must ensure that pressure does not exceed the lowest rated pressure of any component beyond a regulator or limiting device.
- Where a regulator failure could create a hazard, use a **pressure relief valve** or an independent limiting device downstream of the regulator. A regulator alone is generally not accepted as a safety device [Inference, so verify against the risk assessment outcome].
- A pressure gauge or pressure sensor at the point of use helps verification and maintenance.
- Pressure also determines force. For an actuator of piston area $A$:

$$F = p\,A$$

and lowering the regulated pressure is the most direct way of reducing crush and pinch force.

- **Pressure intensification:** with meter-out speed control on a double-acting actuator, the exhaust chamber can reach a pressure above supply pressure. If the effective areas on the two sides are $A_1$ (driven side) and $A_2$ (exhaust side, reduced by the rod), the exhaust-chamber pressure at very light load can approach:

$$p_2 \approx p_1\,\frac{A_1}{A_2}$$

This must be taken into account when rating components on the exhaust side.

#### Loss, Drop, and Restoration of Pressure or Power

The standard requires that **loss, fluctuation, or restoration of pressure or power must not create a hazard**. For end effectors this means analyzing each of these events:

| Event | Hazard to evaluate | Typical design response |
| --- | --- | --- |
| Supply pressure drops gradually | Grip force falls below the holding requirement | Pressure monitoring, sensor-confirmed hold, mechanical retention, program stop on low pressure |
| Sudden loss of supply (air failure, hose burst) | Part dropped, or jaws open | Self-locking or spring-retained gripper, check valve plus local accumulator for vacuum |
| Electrical power loss | Valve changes state | Select valve type with a defined and safe de-energized state |
| Restoration of supply | Uncontrolled jaw or slide movement | Soft-start valve, defined valve positions, restart only on operator command |
| Restoration of electrical power | Bistable valve or PLC output state mismatch | Reset logic and commanded state verification |

#### Preventing Unexpected Start-Up

- Pneumatic systems must not start unexpectedly when pressure is restored after an isolation, emergency stop, or air failure.
- A common technique is a **soft-start/quick-exhaust valve** at the supply, which raises pressure gradually (so that pistons do not slam) and then opens fully once a threshold is reached, and which also dumps pressure quickly when switched off.
- Restart should require a deliberate action (reset, start command) rather than occurring automatically.
- Valves should be set so that on repressurization, actuators move to or stay in a safe position. For grippers, this depends on whether the safe condition is gripped or released, and the answer depends on the hazard analysis. For a part-holding gripper, a dropped part is often the dominant hazard. For a gripper near an operator, a closing jaw may be the dominant hazard. Both cases cannot always be satisfied simultaneously, so the decision must be documented.

#### Energy Isolation and Release of Stored Energy

- The system must have a **means of isolating** it from the pneumatic supply. The device should be **lockable** in the off position (to support lockout/tagout), and in the isolated position it should **vent downstream pressure to atmosphere**.
- After isolation, **residual energy** must be dischargeable and verifiable. This includes pressure trapped in tubing, accumulators, closed-center valve sections, and actuator chambers.
- A **pressure indicator** downstream of the isolation point lets maintenance staff confirm zero pressure. Provide a means of venting trapped sections (for example, a manual bleed valve).
- Ensure that exhausting does not cause a hazardous movement. A suspended load can fall or a spring-loaded jaw can snap shut when pressure is released, so the load must be supported before venting.
- Do not rely on a normally closed valve alone to hold energy for maintenance. Valve leakage and internal cross-connections can allow pressure to creep.

#### Holding of Loads and Gravity

- Pneumatic cylinders and grippers are not reliable holding devices on their own. Seal leakage and valve leakage allow slow creep and drift, especially after the air is switched off.
- Where a load can fall and cause harm, use a **mechanical lock** or a self-locking gripper design, or a **rod lock** (a mechanical clamp on the piston rod that engages when pressure is lost).
- Vertical axes need a risk assessment of gravity-driven movement upon pressure loss, and the movement can be faster than normal operation.
- Check valves and pilot-operated check valves can reduce movement but do not replace mechanical retention for high-risk loads [Inference, so rely on the risk assessment].

#### Safety-Related Control Functions and Performance Level

When a pneumatic valve is part of a safety function (for example, a dump valve that must release pressure when a guard door opens), ISO 13849-1 applies:

- The **performance level (PL a to e)** required depends on severity, frequency of exposure, and possibility of avoiding the hazard.
- Pneumatic components can contribute **well-tried component** or **well-tried safety principle** status as defined in ISO 13849-2, which includes pneumatic-specific provisions, so verify the specific criteria in that document.
- Higher PLs usually require **redundancy** (two valves in series or parallel in a safe arrangement) with **monitoring** (for example, position sensing on a valve spool) to detect faults.
- Reliability data comes from the manufacturer, typically as $B_{10d}$ (the number of cycles after which 10% of components fail dangerously), often determined through ISO 19973 testing.

Mean time to dangerous failure of a channel with $n_{op}$ operations per year:

$$n_{op} = \frac{d_{op}\,h_{op}\,3600}{t_{cycle}}, \qquad MTTF_d = \frac{B_{10d}}{0.1\,n_{op}}$$

where $d_{op}$ is operating days per year, $h_{op}$ operating hours per day, and $t_{cycle}$ the cycle time in seconds. ISO 13849-1 caps $MTTF_d$ at 100 years for calculation purposes.

#### Piping, Hoses, and Fittings

- Select tubes, hoses, and fittings for the maximum pressure with a suitable safety margin, for the temperature, and for the flexing duty. Robot-mounted lines are subject to repeated bending, torsion, and abrasion.
- **Prevent hose whip** if a connection fails: use restraints, shielded routing, and appropriately rated and installed fittings. Cutting or pulling tubing out of push-in fittings and reinserting it incorrectly are common failure modes.
- Route tubing to avoid kinks, tight bending radii, snagging, sharp edges, hot surfaces, weld spatter, and pinch points in moving joints. Allow service loops matching robot motion range.
- Identify lines, particularly where multiple pressures or functions exist (for example, grip, release, blow-off, vacuum) to prevent misconnection. Color-coding or labeling helps.
- Fluid passages through tool changers, rotary unions, and manifolds must also be rated for the system pressure and must not cross-connect when the tool is changed.
- Restrictions in lines affect response time, so the safety design should be validated together with speed requirements.

#### Air Preparation and Air Quality

- Provide **filtration** appropriate to the components' requirements. Contamination shortens seal and valve life and can cause valve spool sticking, which is a failure mode relevant to safety functions.
- Provide **drying** where condensate could freeze, corrode, or contaminate.
- Where lubrication is used, ensure **compatibility of the lubricating fluid** with seals and with components already lubricated. Many modern components are specified for non-lubricated operation, and introducing oil into such systems can wash out factory grease and degrade performance. Follow manufacturer guidance.
- **Shield air preparation components** (filter bowls, lubricator bowls, sight glasses) against impact and, where required, use metal bowls or bowl guards, since a fractured plastic bowl under pressure can eject fragments.
- Specify air purity using ISO 8573-1 classes for particles, water, and oil, and match the class to the most demanding component or process, including food-contact or cleanroom needs.

#### Receivers and Accumulators

- Compressed air receivers and surge tanks must meet the applicable **pressure vessel regulations** for their volume and pressure, and be fitted with the required relief devices, drains, and marking.
- Local accumulators on end effectors (used to maintain grip or vacuum during air loss, or to supply burst flow) store energy that must be **released safely before maintenance** (see the isolation requirements above).
- Mount accumulators securely, away from impact risk, and protect them from damage by the robot's motion and collisions.
- Include **condensate drainage** provisions where water can collect.

#### Exhaust, Noise, and Discharge

- Direct exhaust air away from operators and sensitive areas. High-velocity air can drive debris, and oil mist can contaminate the workplace or product.
- Use silencers, diffusers, or ducted exhaust to limit noise. **Never plug or block an exhaust port** to reduce noise, because blocked exhaust prevents movement, traps pressure, and creates residual energy.
- Blow-off nozzles must be designed so that dead-ended or close-range use does not create a hazardous pressure or jet (for example, OSHA 29 CFR 1910.242(b) addresses cleaning with compressed air in the US; check local rules).
- Silencers must be rated for the application pressure and securely fastened, since vibration can loosen them.

#### Environment, Temperature, and Vibration

- Components must tolerate the ambient temperature range, including heat from nearby processes (welding, casting, ovens) and cold exposure where condensation can freeze.
- Vibration, shock, and acceleration from robot motion can loosen threaded connections, fatigue fittings, and cause nuisance sensor trips. Use appropriate thread locking and mounting.
- Consider ingress protection of valves, sensors, and connectors against dust, coolant, and washdown.

#### Adjustment, Access, and Ergonomics

- Place adjustment devices (flow controls, regulators, needle valves) where they can be reached safely, and make them **tamper-resistant or lockable** after setting so that speed and pressure settings do not change.
- Provide safe access for maintenance without exposure to moving parts or residual pressure.
- Label test points, isolation valves, and exhaust points, so that maintenance staff can identify them without trial and error.

### Application to End-Effectors

#### Loss-of-Air Behavior of Common Gripping Elements

| Element | Behavior on air loss | Safety consideration |
| --- | --- | --- |
| Single-acting, spring-closed (normally closed) gripper | Jaws close or retain grip by spring | Good for part retention, but pinch hazard persists, and the spring force must hold the part against acceleration |
| Single-acting, spring-open (normally open) gripper | Jaws open | Part dropped on air loss, so unsuitable for holding hazardous loads without additional measures |
| Double-acting gripper without memory | Jaw position depends on trapped air and leakage, and may drift open or closed | Not dependable for holding, so add retention or a lock |
| Double-acting gripper with mechanical or spring-assisted lock | Retains grip force after air loss | Preferred for load retention. Verify retention force against the part mass and robot acceleration |
| Vacuum cup with ejector | Vacuum collapses within moments of air loss | Add a check valve and a reservoir if drop is hazardous, and consider a backup vacuum source |
| Vacuum cup with vacuum pump | Vacuum decays more slowly, depending on source and leakage | Confirm decay rate through measurement |
| Pneumatic tool changer | Typically has a mechanical locking mechanism that retains the tool on air loss (verify per product) | Verify that the tool changer cannot release under air loss, and that the lock signals are monitored |
| Pneumatic clamp or fixture | Depends on type (spring-assisted or not) | Lock status sensing and interlocking with the robot |

#### Valve Type and De-Energized State

| Valve type | State on power loss | Safety note |
| --- | --- | --- |
| Single-solenoid 5/2 with spring return | Returns to spring position | Defined state. Choose which function (grip or release) is the default |
| Double-solenoid 5/2 (bistable) | Holds last position (pilot air must still be present) | Does not guarantee a safe state after pilot air loss or mechanical shock. Add reset logic |
| 5/3 closed-center | Traps pressure in both chambers | Can hold position but traps energy that must be vented before maintenance |
| 5/3 exhaust-center (open-center to exhaust) | Both chambers vent | Releases energy but lets the load move |
| 5/3 pressure-center | Both chambers pressurized | Different force behavior, so check against the hazard analysis |

#### Collaborative and Close-Proximity Applications

- Where an end effector operates near people, the **contact force and pressure** that a gripper can apply to a human body region must be evaluated against the applicable limits (see ISO 10218 and ISO/TS 15066 for current guidance and body-region thresholds).
- Gripper design measures: reduced pressure, force-limited actuators, rounded and compliant jaw surfaces, wide finger contact areas, and shielded pinch points.
- Pneumatic compressibility gives some natural compliance, but stored pressure can still produce high forces, particularly in impact and clamping conditions, and the maximum force under fault conditions (regulator failure) must be considered.

#### Blow-Off and Vacuum Release

- Keep nozzle velocity and pressure at levels appropriate for the area. Use nozzles designed to limit hazards and to entrain ambient air.
- Release-by-blow-off must not eject parts or debris toward operators.
- Vacuum release must be controlled so that the part is not dropped prematurely, and sensing should confirm vacuum level before the robot accelerates.

#### Integration with Robot and Cell Safety

- The end effector's pneumatic supply should be **switched off or vented** appropriately on emergency stop, with the effect on the gripped part considered. For instance, venting a gripper that is holding a part over a conveyor drops the part. Retaining the part may be safer, but it keeps stored energy in the system.
- Stop categories for pneumatic energy should be documented in the system risk assessment, including what the tool does on each stop type, and whether the robot's stopping distance and the gripper's retention force remain compatible.
- Sensors that confirm gripper position, part presence, and vacuum level should be wired into the safety or control logic as determined by the risk assessment.

### Compliance Workflow

```mermaid
flowchart TD
    A["Define intended use, limits, and environment"] --> B["Identify pneumatic hazards (ISO 4414 hazard list, ISO 12100)"]
    B --> C["Estimate and evaluate risk"]
    C --> D{"Risk acceptable?"}
    D -->|"No"| E["Reduce risk: inherently safe design first"]
    E --> F["Add safeguarding and safety-related control (ISO 13849-1)"]
    F --> G["Add information for use: diagrams, labels, procedures"]
    G --> C
    D -->|"Yes"| H["Verify design: inspection, measurement, functional tests"]
    H --> I["Acceptance testing at commissioning"]
    I --> J["Document and declare conformity"]
    J --> K["Maintain, inspect, and re-assess after changes"]
    K -->|"Modification or new tool"| B
```

### Loss-of-Air Design Decision Flow

```mermaid
flowchart TD
    A["Analyze air or power loss for each end-effector function"] --> B{"Can a dropped part cause harm?"}
    B -->|"Yes"| C["Use mechanical retention: self-locking gripper, lock, or check valve plus reservoir"]
    B -->|"No"| D{"Can jaw closure or movement on repressurization cause harm?"}
    C --> D
    D -->|"Yes"| E["Use soft-start, defined valve start state, and manual restart"]
    D -->|"No"| F["Standard controlled start"]
    E --> G{"Trapped energy after isolation?"}
    F --> G
    G -->|"Yes"| H["Add vent path, bleed point, pressure indicator, and lockout procedure"]
    G -->|"No"| I["Document the safe state"]
    H --> I
    I --> J["Validate by testing air loss, power loss, and restart"]
```

### Verification and Acceptance Testing

The standard requires that safety requirements be verified, and that the system pass acceptance testing before it enters service. Typical verification methods (a combination of design review, inspection, measurement, and testing) include:

| Verification item | Typical method | Evidence |
| --- | --- | --- |
| Component ratings versus maximum pressure | Design review, datasheet check, pressure measurement under fault | Rating table, measurement log |
| Pressure limiting and relief function | Simulate regulator failure, record resulting pressure | Test report |
| Loss-of-air behavior | Switch off supply with typical loads, observe and record movement and part retention | Test record, video |
| Loss-of-power behavior | De-energize valves and observe state | Test record |
| Restart behavior | Restore supply and power, observe movement | Test record |
| Isolation and venting | Operate isolation valve, confirm pressure indicator reaches zero, confirm no hazardous movement | Test record |
| Hose and fitting integrity | Visual inspection, retention check, leak test | Checklist |
| Leakage | Leak detection (soap solution or ultrasonic), pressure decay measurement | Measurement record |
| Grip retention force | Measure holding force at minimum supply pressure and after air loss | Measurement record |
| Safety-function performance level | Calculation and validation per ISO 13849-1 and -2 | Safety function report |
| Noise | Sound level measurement at the workstation | Measurement report |
| Marking and documentation | Inspection against the information-for-use requirements | Checklist |

Re-verification is needed after significant changes, such as new tooling, different workpieces, changed pressure, or replacement of safety-relevant components.

### Information for Use, Marking, and Documentation

The information-for-use clause expects the supplier or integrator to provide, as applicable:

- **Circuit diagrams** using ISO 1219 symbols, showing component identification, pressures, and flow directions.
- **Parts list** with manufacturer, type, and rating.
- **Operating limits**: maximum and minimum pressure, speed settings, air quality class, ambient conditions.
- **Commissioning, operation, and shutdown instructions**, including safe start-up sequence.
- **Isolation and venting procedure** (lockout/tagout), including the location of isolation valves and bleed points.
- **Maintenance data**: inspection intervals, replacement intervals for hoses, seals, filters, and silencers, and lubrication requirements.
- **Fault finding** information, including how to relieve trapped pressure safely.
- **Marking** of components and the system (maximum pressure, direction of flow, port function) and **warning labels** for residual hazards such as stored energy or pinch points.
- **Residual risk** statement, listing hazards that remain after protective measures.
- **Identification statement**: when a manufacturer claims conformity, the standard specifies the statement format (for example, "Pneumatic system conforms to ISO 4414:2010").

### Maintenance and Lifecycle

- Inspect tubing, fittings, and hoses on a schedule suited to the flexing duty on robot arms. Replace at the first signs of cracking, abrasion, or fitting looseness.
- Replace filter elements, check bowl condition, and drain condensate according to manufacturer intervals and air quality.
- Monitor leakage trends, since growing leakage often precedes failures and increases noise and energy use.
- Inspect and clean silencers, because clogged silencers raise back pressure and change speed and release behavior.
- Check safety-related valves and monitoring devices on the proof-test intervals defined in the safety function validation.
- Before maintenance, follow the documented isolation procedure: stop the machine, isolate and lock, vent, verify zero pressure, and support suspended loads.
- After maintenance, re-pressurize with soft-start, verify behavior, and return to service only after checking that guards and settings are restored.
- Keep records of settings, replacements, and verification results, and re-run the risk assessment when the tool, part, speed, or pressure changes.

### Worked Calculations

**Example**

*Stored pneumatic energy in a tool-mounted accumulator.*

Given: a 2 dm³ (0.002 m³) accumulator at 6 bar gauge (about 7.0 bar absolute) mounted on a robot end effector to keep vacuum running during short supply interruptions. Atmospheric pressure is 101 325 Pa.

The isothermal work available on expansion to atmosphere is:

$$E \approx p_{atm}\,V\,\ln\!\left(\frac{p}{p_{atm}}\right)$$

1. Pressure ratio: $p/p_{atm} = 7.0/1.013 \approx 6.91$, and $\ln(6.91) \approx 1.93$.
2. Energy: $E \approx 101\,325 \times 0.002 \times 1.93 \approx 392$ J.

**Output**

| Quantity | Value |
| --- | --- |
| Accumulator volume | 2 dm³ |
| Absolute pressure | about 7.0 bar |
| Stored energy (isothermal estimate) | about 390 J |

For scale, 390 J is roughly the potential energy of a 5 kg mass raised about 8 m. This is a reference for hazard assessment only. Real energy release depends on how fast the air expands, which is not purely isothermal, so [Inference] the actual usable work is lower than this upper estimate. The accumulator must be vented before maintenance and marked as a stored-energy hazard.

**Example**

*Estimating the time to vent a section to a safe pressure.*

Given: the same 2 dm³ section vented through an exhaust path with sonic conductance $C = 0.5$ dm³/(s·bar) from 7.0 bar absolute to 1.1 bar absolute (0.1 bar gauge).

For choked exhaust flow with an approximately isothermal chamber, the free-air flow is $q \approx C\,p$ and the pressure decays exponentially:

$$p(t) = p_0\,e^{-\,C\,p_{atm}\,t/V} \quad\Rightarrow\quad t = \frac{V}{C\,p_{atm}}\ln\!\left(\frac{p_0}{p}\right)$$

1. Time constant: $V/(C\,p_{atm}) = 2/(0.5 \times 1.013) \approx 3.95$ s.
2. Logarithm: $\ln(7.0/1.1) \approx 1.85$.
3. Time: $t \approx 3.95 \times 1.85 \approx 7.3$ s.

**Output**

| Quantity | Value |
| --- | --- |
| Volume | 2 dm³ |
| Exhaust conductance | 0.5 dm³/(s·bar) |
| Estimated vent time to 0.1 bar gauge (choked-flow model) | about 7.3 s |

Flow stops being choked at lower pressure ratios, and the subsonic regime flows less per unit pressure than the choked model predicts, so the real time is longer. [Inference] Treat 7.3 s as a lower bound and measure the actual decay with a pressure sensor. The isolation procedure should state the minimum wait time and require confirming a zero reading on the pressure indicator.

**Example**

*Gripper clamping force and the effect of a pressure limit.*

Given: a pneumatic gripper cylinder of 20 mm bore, supplied at 6 bar gauge, with a transmission efficiency of 0.8.

1. Piston area: $A = \frac{\pi}{4}(20\ \text{mm})^2 \approx 314\ \text{mm}^2$.
2. Force at 6 bar (0.6 N/mm²): $F \approx 0.6 \times 314 \times 0.8 \approx 151$ N.
3. With a regulator-limited 3 bar: $F \approx 0.3 \times 314 \times 0.8 \approx 75$ N.

**Output**

| Condition | Approximate clamp force |
| --- | --- |
| 6 bar gauge | about 151 N |
| 3 bar gauge (regulated) | about 75 N |

Halving pressure halves the force. If a regulator can fail open and deliver the full 6 bar, the fault-condition force is 151 N regardless of the setpoint, so the risk assessment should consider a pressure relief or limiting device or select a smaller actuator. Compare force against the permissible values for the applicable body regions in the current collaborative-robot guidance.

**Example**

*Performance level input: $MTTF_d$ of a safety valve channel.*

Given (illustrative figures, not from a datasheet): $B_{10d} = 20 \times 10^6$ cycles, operating 220 days per year, 16 hours per day, with a cycle time of 20 s.

1. Operations per year:



   $$n_{op} = \frac{220 \times 16 \times 3600}{20} = 633\,600$$
2. Mean time to dangerous failure:



   $$MTTF_d = \frac{20\,000\,000}{0.1 \times 633\,600} \approx 316\ \text{years}$$
3. ISO 13849-1 limits the value used per channel to 100 years.
4. Component lifetime check: $T_{10d} = B_{10d}/n_{op} \approx 31.6$ years, which exceeds a typical 20-year mission time.

**Output**

| Quantity | Value |
| --- | --- |
| Operations per year | 633 600 |
| Calculated $MTTF_d$ | about 316 years (capped at 100 years in the calculation) |
| $T_{10d}$ | about 31.6 years |

The overall PL also depends on diagnostic coverage, architecture (category), common cause failure measures, and systematic capability, so $MTTF_d$ alone does not set the PL. Use the manufacturer's $B_{10d}$ data and a validated calculation tool.

**Example**

*Thrust from a failed tube (hose whip estimate).*

Given: a 6 mm inner diameter line severed at the end, supplied at 6 bar gauge (7.0 bar absolute), assuming choked flow at the open end. For a choked exit, the thrust is approximately:

$$F \approx A\left[(\kappa+1)\,p^{*} - p_{atm}\right], \qquad p^{*} = 0.528\,p_0$$

1. Exit area: $A = \frac{\pi}{4}(6\ \text{mm})^2 = 28.3\ \text{mm}^2 = 2.83\times10^{-5}$ m².
2. Throat pressure: $p^{*} = 0.528 \times 7.0 = 3.70$ bar.
3. Bracket: $2.4 \times 3.70 - 1.013 \approx 7.86$ bar $= 7.86 \times 10^{5}$ Pa.
4. Force: $F \approx 2.83\times10^{-5} \times 7.86\times10^{5} \approx 22$ N.

**Output**

| Quantity | Value |
| --- | --- |
| Approximate thrust from a severed 6 mm line at 6 bar | about 22 N |

[Inference] This is an upper-bound estimate that neglects upstream restrictions, which reduce the real flow and thrust. A free hose end whips unpredictably, and the hazard comes from the repeated, uncontrolled motion of the loose end rather than from a single steady force. Restraints and correct fittings remain the right protective measures.

### Design Checklist

- Risk assessment performed per ISO 12100, with the pneumatic hazards from the standard's hazard list addressed.
- All components rated above the maximum credible pressure, including regulator failure and pressure intensification.
- Defined, documented safe state on air loss, power loss, and restoration.
- Soft-start or controlled repressurization and manual restart after stops.
- Lockable isolation valve with venting, downstream pressure indicator, and bleed points for trapped sections.
- Load retention by mechanical means where a drop is hazardous.
- Safety-related valve functions assigned a required PL, designed, and validated per ISO 13849-1 and -2.
- Hoses and fittings rated, restrained, routed, and identified, with allowance for robot motion.
- Air preparation matched to component and process requirements, with bowl guards where needed.
- Accumulators and receivers compliant with pressure vessel rules, and venting included in the lockout procedure.
- Exhaust silenced and directed away from personnel, with no blocked ports.
- Contact force on people evaluated in collaborative or close-proximity applications.
- Verification and acceptance tests carried out and recorded.
- Circuit diagram, parts list, settings, maintenance data, and warning labels provided.
- Procedure in place for re-assessment after any change.

### Nonconformance and Troubleshooting

| Observation | Likely issue | Corrective action |
| --- | --- | --- |
| Gripper drops part on air failure during test | Gripper has no retention, or valve default state is wrong | Change to self-locking gripper or add mechanical retention. Verify valve default position |
| Jaws snap closed when air is restored | No soft-start, valve state not defined | Add soft-start valve, define valve start state, require manual restart |
| Pressure remains in the tool after isolation | Closed-center valve or accumulator traps pressure, or no vent path | Add exhaust path or bleed valve, add pressure indicator, update lockout procedure |
| Tubing detaches from fitting | Wrong tube type or diameter, incorrect insertion, wear or fatigue | Use rated tube and fitting combination, restrain lines, replace worn parts |
| Actuator speed or force changes after maintenance | Settings not locked, silencer clogged or changed | Lock settings, record values, inspect silencer condition |
| Excess force measured at the gripper under fault | Regulator failure not considered | Add pressure relief or limiting device, reduce actuator size |
| Noise exceeds target | Unsilenced exhaust or continuous blow-off | Add silencers, pulse the blow-off, review the source |
| Valve fails to switch intermittently | Contamination, condensate, or lubrication incompatibility | Review air preparation, check ISO 8573-1 class, replace valve |
| Documentation does not match installed system | Undocumented modification | Update diagrams and re-run the risk assessment |

### Common Pitfalls

- Treating ISO 4414 as a checklist separate from the machine-level risk assessment, when it is meant to be applied within it.
- Assuming a regulator is a pressure-limiting safety device.
- Relying on a pneumatic cylinder or valve to hold a load after the air is switched off.
- Overlooking trapped energy in closed-center valves and local accumulators.
- Choosing a bistable valve for a safety function without addressing the loss of pilot air or power.
- Using a single valve for a safety function that needs redundancy and monitoring.
- Selecting silencers or flow controls without checking that the safety response (for example, release time or vent time) still meets requirements.
- Mixing lubricated and non-lubricated practices, which causes valve sticking and unpredictable behavior.
- Leaving speed and pressure adjustments unlocked.
- Assuming datasheet fitting ratings hold under continuous robot flexing.
- Omitting the isolation, venting, and verification steps from the maintenance procedure.
- Failing to re-assess after changing tooling, pressure, or cycle time.

**Key Points**

- ISO 4414:2010 is the current edition. It sets general safety rules for pneumatic systems and components on machinery and works within the ISO 12100 risk assessment process.
- The core requirements are: components rated for the maximum credible pressure, controlled behavior on loss or restoration of pressure or power, prevention of unexpected start-up, lockable isolation with venting, safe discharge of stored energy, and secure piping and hoses.
- Pneumatic actuators are not reliable load-holding devices. Use mechanical retention where a drop or movement could cause harm.
- Safety-related pneumatic control functions follow ISO 13849-1 and -2, and need validated performance levels with redundancy and monitoring at higher levels.
- Stored energy in accumulators, closed-center valves, and trapped tubing must be vented and verified before maintenance.
- For end effectors, the key design decisions are the safe state on air loss, force limitation near people, tool-changer locking, and vacuum retention.
- Verification, acceptance testing, and complete information for use (diagrams, labels, procedures) are part of conformity, not optional extras.
- Always confirm the current edition, national modifications, and legal requirements, and measure the real system. Behavior varies with product and installation.

**Conclusion**

ISO 4414 turns general machinery safety principles into concrete requirements for compressed-air systems. For pneumatic end effectors, it asks the designer to anticipate every way energy can change, whether through air loss, power loss, restoration, isolation, fault, or maintenance, and to make each outcome safe by design. The strongest measures are inherent ones: lower pressures and forces, retention that does not depend on air, soft-start behavior, and valve states chosen deliberately. Safeguarding, validated safety-related control, and clear documentation then address what design alone cannot remove. Treating the standard as part of the full risk assessment, verifying behavior by test, and re-assessing after every change gives a pneumatic tool that is both safer and easier to maintain.

**Related Topics**

- ISO 12100 risk assessment and risk reduction method
- ISO 13849-1 and ISO 13849-2 performance level determination and pneumatic validation
- ISO 4413 hydraulic counterpart and comparison of requirements
- ISO 10218-1 and ISO 10218-2 end-effector requirements for industrial robots
- Collaborative robot gripper force and pressure limits (ISO/TS 15066)
- Lockout/tagout and control of hazardous energy for pneumatic systems
- Fail-safe gripper and vacuum design for loss of air
- Pneumatic tool changer locking and monitoring
- ISO 1219 circuit diagram conventions for documentation
- ISO 8573-1 air quality classes and air preparation design
- Pressure vessel regulations for receivers and accumulators
- EU Machinery Regulation 2023/1230 transition and conformity assessment
- Reliability data (B10d) and ISO 19973 component testing