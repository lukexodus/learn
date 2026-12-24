## Lockout/Tagout and Safe Tool Changing Procedures


### Purpose and Scope

**Lockout/tagout (LOTO)** is the practice of isolating a machine from every source of hazardous energy, locking (or tagging) the isolating devices in the safe position, releasing or restraining any stored energy, and verifying that the machine really is de-energized before someone works on it. A **safe tool changing procedure** is the controlled sequence for replacing an end-effector or its parts, either automatically by the robot through a tool changer, or manually by a person.

End-effector work is a classic gap in robot safety. Tools are exchanged often, they are the most hazardous part of the cell, they store energy of their own (air pressure, vacuum, springs, capacitors, held workpieces), and the person doing the work has to reach into the robot's working envelope. This reference covers the regulatory framework, the energy sources in a tooled robot cell, a full lockout procedure, the alternatives used for routine tool changes, tool-changer interlocks, verification and return to service, and documentation and training.

**Key Points**

- LOTO is designed for **servicing and maintenance**, where a person is exposed to unexpected start-up or release of energy. Normal production with effective safeguarding is generally outside it, and the approach differs by jurisdiction.
- In the United States, 29 CFR 1910.147 contains a narrow **minor servicing exception**. Minor tool changes and adjustments during normal production are not covered if they are routine, repetitive, and integral to the use of the equipment for production, provided the work uses alternative measures that give effective protection.
- The exception must be **demonstrated case by case**, and it fails if any element is missing. If it does not apply in full, the lockout standard applies.
- A robot cell has **more energy types** than the electrical supply: compressed air, vacuum, gravity on arm axes, springs, capacitors, hot or rotating tools, and process energy such as welding current or laser power.
- **Passive safe states** (a gripper that holds without power, a changer that stays locked without air, brakes that engage on power loss) make tool changes safer, but they also create stored-energy and release problems that the procedure must address.
- This reference is technical background, not legal advice. Requirements vary by country, industry, and employer, and the current regulatory text and applicable standards must be checked.

### Regulatory and Standards Landscape

| Source | Scope | Relevance to tooling |
| --- | --- | --- |
| 29 CFR 1910.147 (United States, general industry) | Control of hazardous energy: energy control program, machine-specific procedures, lockout and tagout devices, training, periodic inspection | Applies to servicing and maintenance of robot cells and tools; contains the minor servicing exception |
| Subpart O machine guarding (29 CFR 1910.211 and following) | Machine guarding requirements | Referenced as the source of "alternative measures" for exempt minor servicing |
| ANSI/A3 R15.06-2025 (US adoption of ISO 10218-1 and -2) | Industrial robot safety, including information for use and maintenance | Requires cell safety design and instructions for safe maintenance |
| ISO 10218-2 | Safety requirements for robot applications and cells (the integrator's standard) | Requires that the application supports safe maintenance, with information for use |
| ISO 14118 | Prevention of unexpected start-up | Requires means of isolating machines from energy sources and dissipating or retaining stored energy |
| ISO 12100 | Risk assessment and risk reduction | Covers maintenance tasks as part of the hazard analysis |
| IEC 60204-1 | Electrical equipment of machines | Isolating devices, lockability, residual voltage limits after disconnection |
| ISO 4414 and ISO 4413 | Pneumatic and hydraulic fluid power safety | Isolation and exhaust or pressure release means |
| CSA Z460 (Canada) | Control of hazardous energy: lockout and other methods | Canadian counterpart framework |
| EU work equipment rules (for example Directive 2009/104/EC) and national laws | Use of work equipment by workers | Maintenance procedure obligations [verify against national implementation] |

#### The US Minor Servicing Exception

OSHA's text states that minor tool changes and adjustments, and other minor servicing activities that take place during normal production operations, are not covered if they are routine, repetitive, and integral to the use of the equipment for production, and if the work is performed using alternative measures that provide effective protection.

Points that determine whether the exception can be used:

- **All elements must apply**: routine, repetitive, integral to production, during normal production operations, and protected by alternative measures. If the exception is not met in full, lockout/tagout applies and all potentially hazardous energy must be rendered safe.
- **Alternative measures** that OSHA describes as acceptable include specially designed tools, remote devices, interlocked barrier guards, and local disconnects or control switches under the exclusive control of the employee doing the servicing. They must let the employee do the task without exposure to unexpected energization or activation, or release of stored energy.
- **Control reliability** has been described in OSHA interpretations as an acceptable method: a circuit meeting the control reliability and control-component-failure-protection requirements of the machine-tool safety standard ANSI B11.19 was identified as providing alternative safeguarding for this exception. In terms used elsewhere in this curriculum, this corresponds to a safety-related control function designed to a documented reliability level.
- **The employer carries the burden** of demonstrating, case by case, that the exception applies.
- Practitioners commonly note that if the task requires removing or bypassing a guard, or putting any body part in a danger zone, the exception is hard to justify unless every element is met.

Other points commonly summarized from the standard and its interpretations, which should be confirmed in the current text:

- Where an energy-isolating device can be locked out, lockout is used unless the employer shows that tagout gives full employee protection, with an additional safety measure.
- Machine-specific written procedures are required, with a narrow exception when all listed conditions are met.
- A lockout or tagout device is normally removed by the employee who applied it, with a documented alternative procedure for exceptional cases.
- A secondary source reports an October 2024 OSHA letter stating that alternative methods in the ANSI/ASSP Z244.1 standard do not on their own satisfy 1910.147 [Unverified: confirm with the OSHA letter itself].

### Energy Sources in a Tooled Robot Cell

| Energy | Where it appears | Isolation | Dissipation and restraint | Tooling-specific notes |
| --- | --- | --- | --- | --- |
| Mains electrical | Main disconnect, robot controller, drives, peripherals | Lockable disconnect or breaker | Wait for discharge, verify zero voltage | Separate tool power circuits may be fed from another panel |
| Control and auxiliary power | 24 V supplies, safety circuits, networked I/O | Lockable breaker | Verify de-energized | Tool-side devices may be powered from a separate source |
| Stored electrical | Drive DC link capacitors, supercapacitors in tool electronics | None (it is stored) | Discharge time, bleed resistors, manufacturer wait time | Some electric grippers keep a brake or hold circuit alive from stored energy |
| Gravity (arm axes) | Vertical or tilted axes, tool and payload overhang | Not isolatable | Mechanical block, support, brake status check | Brake release for manual movement can drop the arm or tool |
| Gravity (tool and workpiece) | Tool on the flange, part in gripper, tool in rack | Not isolatable | Support tool and part, place tool in stand | Unlocking the changer releases the tool |
| Stored mechanical (springs) | Gripper springs, changer lock springs, balancers, clamps | Not isolatable | Block, release by designed procedure, handle as preloaded | Spring-closed grippers keep clamping after energy is removed |
| Pneumatic | Tool air lines, gripper cylinders, valves, accumulators | Lockable shut-off valve with exhaust | Exhaust, check gauges, bleed trapped volumes | Check valves trap pressure downstream of the lockout valve |
| Vacuum | Reservoirs, cups, ejector lines | Isolation valve, shut off supply | Vent to atmosphere | Released vacuum drops the part |
| Hydraulic | Press tools, clamps, high force tools | Lockable valve | Bleed, accumulator release | High pressure can inject fluid |
| Kinetic | Spindles, deburring tools, grinding wheels | Remove power | Wait for run-down, brake | Coast-down time can be long |
| Thermal | Welding torches, heated tools, hot parts | Cool down | Wait for temperature | Burn hazard remains after de-energization |
| Process energy | Welding supply, plasma, laser source, dispensing pumps | Process-specific lockout (including laser source and shutter) | Process-specific | Laser radiation and arc flash may not be stopped by robot power removal |
| Chemical | Coolant, adhesive, gas | Isolate supply | Vent and drain | Exposure during tool change |
| Magnetic | Magnetic grippers | Cut current; permanent magnets cannot be switched off | Mechanically restrain | Permanent and electro-permanent magnets keep holding |
| Software or remote start | Network commands, remote enable, scheduled tasks | Disable remote enable, lock out the controller | Verify | A remote command must not be able to start the cell during work |

(svg_diagram) Energy isolation map for a tooled robot cell

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="sans-serif" font-size="13">
<title>(svg_diagram) Energy isolation map for a tooled robot cell</title>
<rect x="10" y="10" width="760" height="340" fill="#fafafa" stroke="#999" />
<text x="20" y="32" font-weight="bold">(svg_diagram) Isolation points, stored energy, and verification</text>
<rect x="30" y="60" width="120" height="44" fill="#dbeafe" stroke="#1d4ed8" />
<text x="42" y="86">Mains supply</text>
<rect x="190" y="60" width="140" height="44" fill="#fef9c3" stroke="#a16207" />
<text x="198" y="80" font-size="12">Main disconnect</text>
<text x="198" y="96" font-size="11">LOCK 1</text>
<rect x="370" y="40" width="160" height="40" fill="#dcfce7" stroke="#15803d" />
<text x="380" y="65" font-size="12">Robot controller, drives</text>
<rect x="370" y="90" width="160" height="40" fill="#dcfce7" stroke="#15803d" />
<text x="380" y="115" font-size="12">Tool power and signals</text>
<line x1="150" y1="82" x2="190" y2="82" stroke="#000" stroke-width="2" />
<line x1="330" y1="82" x2="370" y2="60" stroke="#000" stroke-width="2" />
<line x1="330" y1="82" x2="370" y2="110" stroke="#000" stroke-width="2" />
<rect x="30" y="170" width="120" height="44" fill="#dbeafe" stroke="#1d4ed8" />
<text x="42" y="196">Compressed air</text>
<rect x="190" y="170" width="140" height="44" fill="#fef9c3" stroke="#a16207" />
<text x="198" y="190" font-size="12">Lockable shut-off</text>
<text x="198" y="206" font-size="11">and exhaust, LOCK 2</text>
<rect x="370" y="170" width="160" height="44" fill="#fce7f3" stroke="#be185d" />
<text x="380" y="190" font-size="12">Tool changer and tool</text>
<text x="380" y="206" font-size="11">trapped air, springs, vacuum</text>
<line x1="150" y1="192" x2="190" y2="192" stroke="#000" stroke-width="2" />
<line x1="330" y1="192" x2="370" y2="192" stroke="#000" stroke-width="2" />
<rect x="30" y="270" width="200" height="50" fill="#ede9fe" stroke="#6d28d9" />
<text x="42" y="291" font-size="12">Arm and tool gravity</text>
<text x="42" y="309" font-size="11">Block or support, LOCK 3 on block</text>
<rect x="290" y="270" width="240" height="50" fill="#fef2f2" stroke="#dc2626" />
<text x="302" y="291" font-size="12">Verify: zero voltage, zero pressure,</text>
<text x="302" y="309" font-size="11">no motion on try-start, tool secure</text>
<rect x="580" y="60" width="170" height="260" fill="#f0f9ff" stroke="#0369a1" />
<text x="592" y="84" font-weight="bold" font-size="12">Personal locks</text>
<text x="592" y="106" font-size="11">Each person adds own lock</text>
<text x="592" y="124" font-size="11">to the group lockbox</text>
<text x="592" y="152" font-weight="bold" font-size="12">Process lockouts</text>
<text x="592" y="174" font-size="11">Welding supply, laser source</text>
<text x="592" y="192" font-size="11">and shutter, dispensing pump</text>
<text x="592" y="220" font-weight="bold" font-size="12">Remote enable</text>
<text x="592" y="242" font-size="11">Disabled and locked at</text>
<text x="592" y="260" font-size="11">the controller</text>
</svg>

### Energy Control Program Elements

The structure below follows the elements of a typical hazardous energy control program (for example the program elements of 29 CFR 1910.147). Verify paragraph references and details in the current text.

| Element | Content |
| --- | --- |
| Written procedure | Machine- or cell-specific procedure listing energy types, isolation points, steps, and verification |
| Authorized employees | Trained persons who apply locks and perform servicing |
| Affected employees | People who operate or work near the equipment and must understand the lockout |
| Lockout and tagout devices | Durable, standardized, identifiable by user, used only for energy control |
| Application sequence | Preparation, shutdown, isolation, device application, stored energy release, verification |
| Group lockout | A group lockbox where each person adds a personal lock |
| Shift and personnel changes | Orderly transfer of lockout control between shifts |
| Outside personnel | Contractors and integrator staff coordinated under the program |
| Periodic inspection | Procedure checks at least annually, documented |
| Training and retraining | On hire, on changes of equipment, process, or procedure |
| Release from lockout | Tools removed, guards in place, people clear, locks removed by their owners |
| Testing or positioning under power | A controlled temporary re-energization for testing, with defined steps |

### Lockout Procedure for a Tooled Robot Cell

The following is a representative sequence for a full lockout during tool or gripper maintenance. Each cell needs its own written procedure based on its actual isolation points.

| Step | Action | Tooling points |
| --- | --- | --- |
| 1. Prepare | Review the procedure, identify energy sources, notify affected people | Include tool-side energies and process energies |
| 2. Stop normally | Use the normal stop; bring the robot to the defined service position | Return the tool to the stand where the task allows; do not leave a held part where releasing it will drop it |
| 3. Make the tool safe | Put workpieces down, close or open the gripper as the procedure states, retract blades and process heads | Consider the safe state of the gripper: a spring-closed gripper will stay clamped, an air-held gripper will release on exhaust |
| 4. Isolate electrical energy | Open and lock the main disconnect, tool power breaker, and any separate peripheral supplies | Lock out welding or laser supplies and shutters |
| 5. Isolate fluid energy | Close and lock the pneumatic, hydraulic, and vacuum isolation valves | Use a valve with exhaust so downstream pressure is released |
| 6. Disable remote starts | Disable network enable, remote start, and scheduled tasks | Lock out the controller mode selector as the procedure requires |
| 7. Release and restrain stored energy | Exhaust trapped air, vent vacuum, wait for capacitor discharge, wait for tool run-down, cool hot tools | Support the arm and tool before releasing brakes or unlocking the changer |
| 8. Apply locks and tags | Each person applies a personal lock (or uses a group lockbox) with a tag identifying the owner | Mark the tool stand and changer as under lockout |
| 9. Verify | Confirm isolation and zero energy | Zero voltage measurement, gauges at zero, tool secured, no motion on a controlled try-start from the normal controls with everyone clear |
| 10. Do the work | Perform the tool or gripper task | Treat any suspect residual energy as live |
| 11. Prepare to return | Check the tool, remove tools and materials, refit guards, confirm that people are clear | Confirm the tool is mounted and locked correctly, with the right data |
| 12. Remove locks | Each lock removed by its owner, with the documented exceptional procedure only when required | Notify affected people |
| 13. Restore energy | Re-energize in a defined order, with controlled pressure restoration | Soft-start pneumatics; avoid sudden jaw movement |
| 14. Return to service | Reset, check tool state, test at reduced speed before normal production | Confirm tool center point, payload data, and safety parameters |

#### Stored Energy Dissipation Time

Some dissipation times can be estimated, but the actual verification is by measurement and by manufacturer wait times. Two first-order models:

For a capacitor discharging through a bleed resistance:

$$t = R\,C\,\ln\frac{V_0}{V_{safe}}$$

For trapped pneumatic pressure exhausting with an effective conductance (a simplified linear model):

$$t = \frac{V}{C_{exh}}\,\ln\frac{p_0}{p_{safe}}$$

**Example**

```python
from math import log

def capacitor_discharge_time(r_ohm, c_farad, v0, v_safe):
    """Time (s) for a capacitor voltage to fall from v0 to v_safe through a bleed resistor."""
    tau = r_ohm * c_farad
    return tau, tau * log(v0 / v_safe)

def pneumatic_bleed_time(volume_l, exhaust_lps, p0_bar, p_safe_bar):
    """First-order estimate (s) for trapped pressure to fall to p_safe_bar."""
    tau = volume_l / exhaust_lps
    return tau, tau * log(p0_bar / p_safe_bar)

# Illustrative values only
tau_c, t_c = capacitor_discharge_time(r_ohm=10_000, c_farad=2e-3, v0=560.0, v_safe=60.0)
print(f"Capacitor: tau = {tau_c:.1f} s, time to 60 V = {t_c:.1f} s")

tau_p, t_p = pneumatic_bleed_time(volume_l=2.0, exhaust_lps=0.5, p0_bar=6.0, p_safe_bar=0.1)
print(f"Pneumatic: tau = {tau_p:.1f} s, time to 0.1 bar = {t_p:.1f} s")
```

**Output**



```
Capacitor: tau = 20.0 s, time to 60 V = 44.7 s
Pneumatic: tau = 4.0 s, time to 0.1 bar = 16.4 s
```

These numbers are illustrative and demonstrate why waiting is part of the procedure: a passive bleed alone can take far longer than the few seconds that electrical equipment standards typically expect for residual voltage, which is why drives use active discharge and publish their own wait times (IEC 60204-1 sets residual voltage limits after disconnection; confirm the values in the current edition) [Inference]. The manufacturer's published wait time, the voltage measurement, and the pressure gauge reading govern, not the estimate.

### Safe Tool Changing: Two Distinct Cases

#### Case A: Automatic Tool Change by the Robot

The robot places its tool in a stand and picks up another through the tool changer. No person handles the tool, but the sequence still has to be safe, and a person must not be exposed to the tool stand during the sequence.

| Stage | Interlock or check | Purpose |
| --- | --- | --- |
| Approach | Robot at tool-change speed limit, tool stand zone clear (door closed or light curtain unbroken) | Prevent exposure during motion |
| Docking | Position verified by sensors or taught position with a position check | Tool seated before unlocking |
| Tool power removal | Tool outputs de-energized, process stopped, valves in safe state before decoupling | Avoid arcing at contacts and spurious actuation |
| Unlock | Allowed only when the tool is in the stand, the robot is stopped, and the tool-present sensor is active | Prevent dropping the tool |
| Release | Changer unlocked, lock sensors confirm, robot retracts | Confirm clean separation |
| Pick-up | Master aligned to the new tool, tool-present confirmed | Prevent a missed coupling |
| Lock | Lock command, lock-state sensors confirm locked | Prevent motion with an unlocked tool |
| Verification | Lock confirmed before motion, tool identity read and compared with the expected tool, communications restored | Prevent the wrong tool or a half-engaged tool |
| Data update | Tool center point, payload, and tool-specific safety limits switched for the new tool | Keep stopping behavior and limits correct |

The unlock interlock is a **safety function** whenever a dropped or released tool could injure someone. As with other safety-related control functions, it is specified with a required reliability level from the risk assessment and implemented in safety-rated logic (a Performance Level under ISO 13849-1 or a Safety Integrity Level under IEC 62061), with dual-channel monitoring of lock and tool-present sensors where required.

Changer pass-through hazards:

- **Electrical contacts** should not be opened under load, since arcing and spurious signals can occur. Switch off tool power first unless the contacts are rated for hot-plugging.
- **Pneumatic ports** commonly include check valves that retain pressure in the tool when it decouples. A tool in the stand may therefore hold pressure and stored energy.
- **Lock mechanisms** may be spring-held or pneumatically driven. Verify behavior when air is lost with the tool on the flange and with the tool in the stand.
- **Hot-plug devices** such as fieldbus modules in the tool take time to restart after a change, so the sequence waits for the ready signal before enabling the tool.

#### Case B: Manual Tool Change by a Person

A person replaces the tool, gripper fingers, pads, cups, consumables, or the whole end-effector. Two approaches exist, and the choice must be justified in the risk assessment and documentation.

| Approach | When it applies | Requirements |
| --- | --- | --- |
| Full lockout/tagout | Maintenance, repair, non-routine changes, or any change where the minor servicing exception is not fully met | Complete energy isolation, locks and tags, stored energy release, verification |
| Alternative measures (minor servicing exception, in the US) | Routine, repetitive tool changes integral to production, with effective alternative protection | Interlocked guards or light curtains at a dedicated tool-change zone, safety-rated stop of the robot in a defined position, lockable local disconnect or control switch under the exclusive control of the person, specially designed tools, safe tool stand, safe handling of tool-side energies |

Design features of a dedicated **manual tool-change station** (an alternative-measure approach):

- Robot goes to a **defined service position**, confirmed by safe position monitoring or by position sensors.
- Entry through an **interlocked door** with guard locking, or a **light curtain**, so that the robot stops and cannot restart while the person is in the zone.
- A **key or lockable switch** under the person's control that keeps the robot in a safe state while they work, with the key removed and carried by that person.
- The **tool is supported** by a stand, a handling aid, or a lift, so the person never holds the weight when the lock opens.
- **Tool-side energy** is removed or contained by design: pneumatic supply to the tool exhausted by a valve under the same lock, tool electrical power off, processes locked out.
- **Restart** requires a deliberate reset from outside the zone after a check that the zone is clear.

```mermaid
flowchart TD
    A["Tool change or servicing task identified"] --> B{"Routine, repetitive, and integral to production?"}
    B -- "No" --> L["Full lockout/tagout"]
    B -- "Yes" --> C{"Alternative measures give effective protection against unexpected energization and release?"}
    C -- "No" --> L
    C -- "Yes" --> D{"Guard removed or bypassed, or body part in danger zone?"}
    D -- "Yes, and measures not complete" --> L
    D -- "No or fully protected" --> E["Use dedicated tool-change station: interlocked access, safe stop, local control under exclusive control, supported tool, tool energies safe"]
    L --> F["Isolate, release stored energy, lock, verify, work"]
    E --> G["Work, then deliberate reset from outside the zone"]
    F --> H["Return to service: inspect, remove locks, restore energy, test at reduced speed"]
    G --> H
    H --> I["Update tool data and verify safety parameters"]
```

### Tool-Specific Hazards During Changes

| Tool | Hazard during change | Procedure points |
| --- | --- | --- |
| Pneumatic gripper | Residual pressure, jaw movement on exhaust, trapped air | Exhaust to zero, restrain jaws, handle spring force |
| Spring-closed gripper | Jaws remain clamped | Use designed manual release, support the part |
| Electric gripper | Stored charge, brake release, motion on re-energization | Wait for discharge, verify no motion on try-start, avoid auto-release on power-up |
| Vacuum gripper | Part drop when vacuum is released | Support part before venting; release in a controlled way |
| Magnetic gripper | Permanent or electro-permanent magnet keeps holding | Mechanical removal procedure; crush and pinch hazard |
| Welding torch | Live voltage, hot nozzle, wire feed, arc flash | Lock out the welding power source, cool down, handle wire feed |
| Laser head | Laser radiation, reflected beams | Lock out the laser source and shutter; follow laser safety rules |
| Spindle or deburring tool | Run-down time, sharp cutters | Wait until fully stopped, handle blades with protection |
| Screwdriver or nutrunner | Torque reaction, stored energy in air tools | Isolate air, secure the tool |
| Dispensing or sealing head | Pressurized lines, chemical exposure | Depressurize and drain, personal protective equipment |
| Press or riveting tool | Hydraulic or stored energy | Lock out and bleed, block moving parts |
| Tool changer | Lock pistons, springs, trapped air | Treat changer as stored-energy equipment; follow vendor release procedure |

A related problem is the **gripper safe state**. A gripper designed to hold on loss of power or air protects against dropped loads in operation, but during a lockout the same design means the held part stays clamped and stored spring or trapped energy remains. The lockout procedure has to address how the part is supported and how the gripper is released safely.

### Lockable Isolation Devices and Cell Design for Maintenance

Designing the cell so it can be locked out reliably reduces reliance on procedure alone. ISO 14118 expects machines to provide means of isolation and of dissipating or retaining stored energy.

| Design feature | Purpose |
| --- | --- |
| Main electrical disconnect with lockable handle, located at the cell entry | Single clear isolation point |
| Separate lockable breakers for tool power and process equipment | Allows tool work without isolating everything |
| Lockable pneumatic isolation valve with exhaust, near the entry, with a pressure gauge downstream | Isolation, venting, and verification in one place |
| Exhaust provisions for trapped volumes (manual bleed valves on tools and accumulators) | Release of downstream pressure |
| Isolation of vacuum supply and venting provision | Controlled release of vacuum |
| Mechanical arm support points and tool stand | Restraint against gravity |
| Lockable tool stand and changer release positions | Prevent unintended release |
| Lockable controller mode selector and remote enable disconnect | Prevent software or network start |
| Single isolation panel combining electrical and pneumatic locks with a group lockbox | Simplifies group lockout |
| Labeling of isolation points, energy types, and tool-side energies, with a drawing | Reduces errors |
| Passive safe states where risk assessment allows | Fewer energy sources to manage |

For cord-and-plug equipment, unplugging can serve as isolation if the plug stays under the exclusive control of the person doing the work.

### Machine-Specific Procedure Template

```yaml
lockout_procedure:
  id: LOTO-CELL-07-TOOL
  scope: robot cell 7, end-effector and tool changer maintenance
  authorized_personnel: [maintenance technicians trained on cell 7]
  affected_personnel: [cell operators, material handlers]
  energy_sources:
    - { type: electrical_mains, isolation: "Main disconnect D1 (lock)", verify: "voltage test at robot controller input" }
    - { type: electrical_tool, isolation: "Tool power breaker Q5 (lock)", verify: "voltage test at tool connector" }
    - { type: stored_electrical, release: "drive wait time per manufacturer", verify: "voltage test at DC link terminals" }
    - { type: pneumatic, isolation: "Shut-off and exhaust valve V1 (lock)", release: "bleed valves B1 and B2", verify: "gauges G1 and G2 read zero" }
    - { type: vacuum, isolation: "Vacuum supply valve V3 (lock)", release: "vent valve", verify: "gauge G3 at atmosphere" }
    - { type: gravity_arm, restraint: "mechanical support block at axis 2", verify: "block seated" }
    - { type: process_energy, isolation: "welding power source (lock), laser shutter (lock)", verify: "source off indicators" }
    - { type: remote_enable, isolation: "controller key selector in locked service position" }
  steps:
    - "Notify affected personnel"
    - "Stop cycle normally; move robot to service position; put workpiece down"
    - "Isolate electrical, pneumatic, vacuum, process, and remote enable"
    - "Release and restrain stored energy; cool hot tools"
    - "Apply personal locks and tags; use group lockbox"
    - "Verify zero energy and attempt controlled try-start with everyone clear"
  return_to_service:
    - "Remove tools and materials; refit guards; confirm personnel clear"
    - "Remove locks by owners; notify affected personnel"
    - "Restore electrical, then pneumatics gradually; controller reset"
    - "Check tool state, tool identity, tool data, and safety parameters"
    - "Test at reduced speed before production"
  inspection: annual review of this procedure
```

### Control Logic Sketch: Tool Change Sequence

The following IEC 61131-3 Structured Text sketch shows **non-safety** sequencing of an automatic tool change. The unlock permission itself must be enforced by safety-rated hardware or logic, because a software-only interlock does not give the reliability a safety function requires. Names are illustrative.

```pascal
TYPE ToolChangeState : (IDLE, APPROACH, DOCKED, TOOL_POWER_OFF, UNLOCKED, PICKUP, LOCKED_VERIFY, DATA_SWITCH, DONE, FAULT);
END_TYPE

VAR
    st                : ToolChangeState := IDLE;
    reqChange         : BOOL;
    robotStopped      : BOOL;    // from safe stop monitoring
    zoneClear         : BOOL;    // tool stand zone guard or light curtain healthy
    toolInStand       : BOOL;    // tool-present sensor at stand
    lockOpenFb        : BOOL;    // changer lock sensor: unlocked
    lockClosedFb      : BOOL;    // changer lock sensor: locked
    toolIdOk          : BOOL;    // identity read matches expected tool
    toolPowerOn       : BOOL;
    cmdUnlock         : BOOL;
    cmdLock           : BOOL;
    timeout           : TON;
END_VAR

CASE st OF
    IDLE:
        IF reqChange AND zoneClear THEN st := APPROACH; END_IF;
    APPROACH:
        // motion to stand handled by robot program at tool-change speed
        IF robotStopped AND toolInStand THEN st := DOCKED; END_IF;
    DOCKED:
        toolPowerOn := FALSE;                 // remove tool power before decoupling
        st := TOOL_POWER_OFF;
    TOOL_POWER_OFF:
        IF NOT toolPowerOn AND zoneClear THEN
            cmdUnlock := TRUE;                // permissive also enforced in safety hardware
            st := UNLOCKED;
        END_IF;
    UNLOCKED:
        IF lockOpenFb THEN cmdUnlock := FALSE; st := PICKUP; END_IF;
    PICKUP:
        IF robotStopped AND toolInStand THEN  // new tool seated at master
            cmdLock := TRUE;
            st := LOCKED_VERIFY;
        END_IF;
    LOCKED_VERIFY:
        IF lockClosedFb AND toolIdOk THEN cmdLock := FALSE; st := DATA_SWITCH; END_IF;
    DATA_SWITCH:
        // switch tool center point, payload, and tool limits; wait for tool ready
        st := DONE;
    DONE:
        reqChange := FALSE; st := IDLE;
    FAULT:
        cmdUnlock := FALSE; cmdLock := FALSE; // hold last mechanical state; require manual reset
END_CASE;

timeout(IN := (st <> IDLE AND st <> DONE AND st <> FAULT), PT := T#30S);
IF timeout.Q THEN st := FAULT; END_IF;
```

**Output**: the sequence unlocks only with the tool in the stand, the robot stopped, the tool power off, and the zone clear, then verifies lock state and tool identity before motion resumes, and any stage that stalls drops into a fault state that requires manual recovery.

### Verification Before Work

| Energy | Verification method |
| --- | --- |
| Electrical | Test for absence of voltage with a rated meter, after proving the meter on a known source |
| Stored electrical | Voltage measurement at the discharge points after the manufacturer's wait time |
| Pneumatic | Downstream gauges at zero; open a bleed point or operate a tool function to confirm no pressure |
| Vacuum | Vacuum gauge at atmospheric |
| Hydraulic | Gauge at zero and bleed confirmed |
| Gravity | Support block in place; confirm the arm does not move when brakes are released in a controlled test, if that test is part of the procedure |
| Tool and changer | Tool secured by stand or support; unlock command has no effect or the tool is held |
| Robot motion | Controlled try-start from the normal controls (pendant and cell controls) with everyone clear; no motion |
| Process | Source indicators off; shutters closed and locked |
| Remote enable | Network and remote commands cannot start the cell |

A try-start test is done **only after** the person has confirmed that everyone is clear of the hazard area and before starting the work, and the controls are returned to the off state afterwards.

### Return to Service

1. Inspect the tool and changer: locking surfaces, seals, springs, cables, connectors.
2. Remove tools, materials, and test equipment from the cell.
3. Refit guards and verify that interlocks, light curtains, and door locks function.
4. Confirm everyone is clear, and notify affected people.
5. Each person removes their own lock; use the documented alternative only for exceptional cases.
6. Restore electrical power, then pneumatics through a soft-start valve or slow pressure ramp, and let the controller boot.
7. Reset faults, verify tool identity and lock state, and verify the safe state of the gripper.
8. Confirm **tool data**: tool center point, payload mass and center of gravity, and any tool-specific safety limits. A mismatch changes stopping distance and force limits.
9. Confirm the safety configuration checksum or parameter identifiers match the approved configuration, where the robot safety controller provides them.
10. Run at reduced speed with the cell empty, then resume production.

### Training, Roles, and Records

| Item | Content |
| --- | --- |
| Authorized employees | Understand energy types, isolation points, verification, and the procedure; trained on tool-specific hazards |
| Affected employees | Understand that locked cells are not to be started or entered |
| Contractors and integrator staff | Brief on the program and coordinate locks |
| Retraining | After changes in equipment, tools, processes, or procedures, and after observed deviations |
| Periodic inspection | Observe a real lockout against the written procedure at least annually, with records |
| Records | Procedures, training, inspections, and incident reviews |
| Change control | A new tool, supplier, or cell change triggers a review of the procedure and the energy list |

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Treating every tool change as exempt minor servicing | Unprotected exposure when the exception does not fully apply |
| Alternative measures that depend on discipline instead of design | Exposure to unexpected energization or release |
| Locking out electrical energy only | Pneumatic, vacuum, gravity, spring, and process energies still act |
| Isolation valve without exhaust, or check valves trapping pressure downstream | Residual pressure moves jaws or tool |
| Releasing arm brakes or unlocking the changer without support | Dropped arm or tool |
| Venting vacuum or air before supporting the held part | Dropped workpiece |
| No wait for capacitor discharge or tool run-down | Shock or contact with moving tool |
| Skipping verification, or verifying with an unproven meter | False sense of isolation |
| Remote or network start not disabled | Unexpected start during work |
| Hot-plugging tool contacts under load | Arcing, damage, spurious signals |
| Unlocking the changer with no check that the tool is in the stand | Tool drops on the floor or on a person |
| Not updating tool center point and payload after a change | Wrong stopping behavior, path errors, and force limits |
| Auto-release or motion on power restoration | Unexpected movement during recovery |
| Lock removed by someone other than its owner without the documented procedure | Worker exposure |
| Procedures not updated after tool or layout changes | Missing energy sources |
| No periodic inspection | Procedure drift |

### Conclusion

Safe tool changing depends on two linked practices: a lockout procedure that treats **every** energy source in a tooled robot cell, including pneumatic, vacuum, gravity, spring, stored electrical, and process energy; and a tool-change design in which automatic changes are protected by interlocks and manual changes are done either under full lockout or at a purpose-built station whose alternative measures actually give effective protection. The US minor servicing exception is narrow and must be demonstrated, so most non-routine tool and gripper work calls for full lockout, verification, and a controlled return to service that includes updating the tool data and checking the safety configuration. Designing cells with accessible lockable isolation, exhaust and bleed provisions, supported tool stands, and passive safe states reduces reliance on procedure, but does not remove the need for written procedures, training, inspection, and review whenever tools or layouts change. All requirements should be confirmed against the current regulations and standards that apply to the site.

### Related Topics

- 29 CFR 1910.147 energy control program elements and OSHA interpretations
- ISO 14118 prevention of unexpected start-up and isolation requirements
- Guarding, light curtains, and tool-stand zone safeguarding
- Gripper safe state and power loss behavior
- Tool changer lock monitoring and tool identification
- Functional safety for tool-change interlocks (ISO 13849-1, IEC 62061)
- Residual energy measurement: capacitor discharge, pneumatic bleed-down, vacuum venting
- Laser and welding source lockout procedures
- Robot arm brake release and axis support procedures
- Group lockout, shift handover, and contractor coordination