## Guarding, Light Curtains, and Cell Safety with Tooling


### Purpose and Scope

A robot cell is made safe by combining **safeguarding** (physical barriers and sensing devices that keep people away from hazards or stop the hazard when a person approaches), **complementary protective measures** (emergency stop, enabling devices, lockout), and **information for use**. The end-effector changes this picture in several ways: it extends the reach of the robot, it is often the most hazardous part of the cell (jaws, blades, torches, lasers, spindles), it can eject or drop workpieces, and its mass lengthens the robot's stopping time and distance.

This reference covers fixed and interlocked guarding, electro-sensitive protective equipment (light curtains and laser scanners), safety distance calculation, tooling-specific cell hazards, access scenarios, integration with the robot safety controller, and validation.

**Key Points**

- Safeguards are chosen from the **application risk assessment** (the integrator's analysis of hazards across all life phases of the robot application, as required by the ISO 10218 series for robot safety). The tool and the workpiece are part of that analysis, not an afterthought.
- A protective device only works if it is placed **far enough away** that the hazard is stopped before a person can reach it. The distance depends on approach speed, detection capability, and the total time to stop, and the stopping time depends on the tool and payload actually mounted.
- Light curtains and laser scanners are covered by the IEC 61496 family; interlocking devices by ISO 14119; guards by ISO 14120; safety distances for reach by ISO 13857; and positioning of protective devices by ISO 13855.
- Tool changes, jam clearing, and maintenance are the **hidden access scenarios** where most guarding weaknesses appear, because the tool has to be handled by a person.
- Reliability of the safety functions built from these devices (stop on guard open, stop on light curtain break, tool-change interlocks) is assessed under ISO 13849-1 (Performance Level a to e) or IEC 62061 (Safety Integrity Level 1 to 3), as for any safety-related control function.

### Cell Spaces and the Role of the Tool

| Term | Meaning | Tooling impact |
| --- | --- | --- |
| Maximum space | The volume the robot's moving parts, including the end-effector and workpiece, can sweep | The tool and workpiece must be included, so a longer tool enlarges it |
| Restricted space | The portion of the maximum space that the robot is limited to by limiting devices (mechanical stops or safety-rated software limits) | Limits must be set with the tool geometry in mind |
| Operating space | The portion actually used for the task | Smaller operating space reduces what must be guarded |
| Safeguarded space | The space protected by the safeguards | Must cover restricted space with margin, plus stopping distance |

**Rule of thumb**: size the guarded area from the **tool tip and the workpiece extremes**, not from the robot flange. Rotation of a long tool at the wrist moves its tip much faster and farther than the flange moves.

### Tooling-Related Hazards That Drive Guarding

| Hazard | Source in the tool or process | Guarding implication |
| --- | --- | --- |
| Crushing and shearing | Gripper jaws, clamps, pressing tools | Prevent hand access to jaws, or limit force when access is intended |
| Cutting and abrasion | Knives, saws, deburring tools, sharp workpieces | Barrier or enclosure, guard with interlock to stop rotating tools |
| Ejection of parts or fragments | Workpiece drop on power loss, tool breakage, grinding wheel failure, chips | Guards with adequate impact resistance and height; panels rated for the energy |
| Entanglement | Rotating spindles, screwdrivers, hoses and cables | Fixed guards, enclosed tool, limited access |
| Process radiation and heat | Welding arc (UV and infrared), laser, plasma, hot parts | Optical screening, interlocked enclosures, laser safety enclosure measures |
| Noise, fumes, dust, fluids | Process tools, coolant, dispensing | Enclosure, extraction, containment of spray |
| Stored energy | Pneumatic pressure, springs, vacuum reservoirs | Exhaust and lockout procedures at tool-change and maintenance |
| Unexpected tool movement during change | Tool changer lock and unlock behavior | Interlock tool-change functions to robot state and zone access |
| Larger-than-expected reach | Long tools, extended workpieces, tool offsets | Include in maximum space and safety distance calculations |

### Safeguarding Device Overview

| Device or measure | Typical standard | Function | Notes for tooling cells |
| --- | --- | --- | --- |
| Fixed guard (fence, panel) | ISO 14120, ISO 13857 | Physical barrier with no opening without tools | Height and gap rules from ISO 13857; impact-rated panels where ejection is possible |
| Interlocked guard (door) | ISO 14119 | Stops hazardous motion when opened; may lock until safe | Use guard locking if the robot cannot stop before a person can reach the hazard |
| Light curtain or grid | IEC 61496-1 and -2 | Stops motion when the sensing field is interrupted | Position by safety distance; manage reflections and blanking; muting needs care |
| Safety laser scanner | IEC 61496-1 and -3 | Detects intrusion into a protective field, often with a warning field | Good for open access or tool-stand zones; dust and shiny surfaces matter |
| Pressure-sensitive mat | ISO 13856-1 | Detects presence by standing | Used inside cells for presence detection, often with a restart lockout |
| Emergency stop device | ISO 13850 | Manual stop initiated by a person | Must be reachable at entry points and operator stations |
| Enabling device | Robot safety standards | Permits motion only with deliberate hold in a middle position | Used for teach and setup inside the cell |
| Restart interlock and reset | ISO 13849 and device standards | Prevents automatic restart after a protective stop | Reset device placed where the whole hazardous area is visible |
| Lockout and tag-out | Organizational | Energy isolation for maintenance | Includes pneumatics, hydraulics, vacuum, and stored energy at the tool |

### Fixed and Interlocked Guarding

#### Fixed Guards

- **Height and gaps** follow ISO 13857 tables for reach over, under, and around guards. Gaps through which a tool or workpiece passes (for example, conveyor openings) must be limited by tunnels or by sensing devices.
- **Material and strength** must withstand ejected workpieces or tool fragments. Impact resistance needs to be considered for polycarbonate windows and sheet panels, with the projectile energy defined by the process (for example, grinding wheel failure).
- **Fixing** should require tools to remove, so guards cannot be taken off casually.
- **Process containment** such as laser enclosures and welding screens may need specific optical density or wavelength rating.

#### Interlocked Guards

An interlocked door stops hazardous motion when opened. ISO 14119 covers the interlocking device and its protection against defeat. Important design choices:

| Choice | Guidance |
| --- | --- |
| Guard locking | Needed when stopping time exceeds the time to reach the hazard after opening; the lock releases only after the hazard has stopped |
| Lock principle | Spring-locked, power-to-release is dependable on power loss but can trap a person unless an escape release exists; power-locked, spring-release gives easy exit but weaker holding |
| Escape release | Internal means to open a locked door from inside, to prevent trapping |
| Coding level | Higher coding (unique coded sensors) reduces defeat by simple substitutes |
| Dual-channel monitoring | Door position and lock state monitored with redundancy so a single fault does not defeat the function |
| Trapped-key or key-exchange systems | Useful where a person must enter, and the key proves the robot is in a safe state |

Guards for robot cells typically have a **stop of the robot** (protective stop) when opened, plus a requirement to **re-enter automatic mode only through a deliberate reset** from outside the cell.

### Light Curtains

#### What They Are

A light curtain (an active opto-electronic protective device, AOPD) is a row of transmitter and receiver elements forming a sensing field. When an opaque object interrupts a beam, the device switches its **OSSD** (output signal switching device) outputs off. The OSSDs connect to a safety controller or safety relay that stops the hazard.

Their general requirements are in IEC 61496-1, and the specific requirements for active opto-electronic devices are in IEC 61496-2. Devices are classified by type, where Type 4 is the highest and is the usual choice for robot cell safeguarding. Common product ratings state PL e and Category 4 for a Type 4 device.

| Parameter | Meaning | Typical values |
| --- | --- | --- |
| Detection capability (resolution) $d$ | Smallest opaque object reliably detected | 14 mm (finger), 30 mm (hand), 40 mm or larger (arm, leg, body) |
| Protected height | Height of the sensing field | Selected to cover the opening |
| Range | Maximum transmitter-receiver distance | From a few meters to tens of meters |
| Response time | Time from beam interruption to OSSD off | Often single-digit to a few tens of milliseconds |
| Outputs | OSSD pair | Two channels, tested continuously |
| Functions | Restart interlock, external device monitoring, blanking, muting | Configurable in the device or controller |

#### Safety Distance

The minimum distance between the sensing field and the hazard comes from the ISO 13855 relationship:

$$S = K\cdot T + C$$

where $S$ is the minimum distance in millimeters, $K$ is the approach speed of the body or body part in millimeters per second, $T$ is the total stopping time in seconds, and $C$ is an additional distance based on how far a body part can penetrate before detection. The total time sums the response time of the protective device, the response of the safety interface (controller or relay), and the machine's own stopping time:

$$T = t_{ESPE} + t_{interface} + t_{stop}$$

For a vertical curtain with detection capability $d$ up to 40 mm and a perpendicular approach, the additional distance is:

$$C = 8\,(d - 14)$$

The commonly applied procedure is: calculate with $K = 2000$ mm/s, and if the result exceeds 500 mm, recalculate with $K = 1600$ mm/s, accepting the result provided it is not below 500 mm. A floor of 100 mm applies to the minimum distance in the simple case. For larger detection capability, or where a person can reach over the field, different $C$ values apply; for a horizontal detection plane, $C$ depends on the height $H$ of the plane, for example in the form $C = 1200 - 0.4H$ with limits on $H$. ISO 13855 was revised in 2024 (third edition), so the current edition must be consulted for the approach speeds, geometry cases, and constants before a design is finalized [Unverified: the specific changes of the 2024 edition are not listed here].

For cases where a person can approach at an angle, or where the field is not perpendicular to the approach direction, the standard gives separate methods, and the distances must be calculated for the real geometry.

#### Tool and Payload Effects on the Safety Distance

$t_{stop}$ is the dominant term in robot cells, and it depends on the **tool, payload, speed, and pose**:

- A heavier tool or payload raises inertia, which lengthens the stop time and stopping distance.
- A long tool moves its tip farther during the stop than the flange moves, which affects where the hazard actually ends up.
- Stopping data from the robot manufacturer is given for defined conditions. The integrator must use data (or measurements) for the **actual tool and payload at the maximum speed and worst-case pose**.
- A stop category matters: a category 1 stop (controlled stop, then power removal) generally has a different timing profile from a category 0 (immediate power removal) or a category 2 stop (controlled stop with power maintained).

**Example: Safety Distance and Sensitivity to Tool Mass**

The inputs are illustrative.

```python
def light_curtain_distance(d_mm, t_espe, t_interface, t_robot_stop):
    """ISO 13855-style distance for a vertical curtain, d <= 40 mm, perpendicular approach."""
    t_total = t_espe + t_interface + t_robot_stop              # seconds
    c = 8.0 * (d_mm - 14.0)                                    # mm
    s_2000 = 2000.0 * t_total + c
    if s_2000 > 500.0:
        s_1600 = max(500.0, 1600.0 * t_total + c)
        return t_total, c, s_2000, s_1600, s_1600
    return t_total, c, s_2000, None, max(100.0, s_2000)

for label, t_stop in [("light tool", 0.250), ("heavier tool", 0.290)]:
    t, c, s2000, s1600, s_use = light_curtain_distance(30.0, 0.015, 0.010, t_stop)
    print(f"{label}: T = {t*1000:.0f} ms, C = {c:.0f} mm, "
          f"S(K=2000) = {s2000:.0f} mm, S(K=1600) = {s1600:.0f} mm -> use {s_use:.0f} mm")
```

**Output**



```
light tool: T = 275 ms, C = 128 mm, S(K=2000) = 678 mm, S(K=1600) = 568 mm -> use 568 mm
heavier tool: T = 315 ms, C = 128 mm, S(K=2000) = 758 mm, S(K=1600) = 632 mm -> use 632 mm
```

A 40 ms longer robot stop caused by a heavier tool moves the minimum mounting distance by 64 mm. This is why a tool or payload change requires the safety distance to be re-verified, even if the light curtain itself has not changed. The simplified code ignores other cases in the standard (angled approach, reach-over, access beside the field) and is not a substitute for the full calculation.

#### Light Curtain Issues Specific to Tooling Cells

| Issue | Description | Mitigation |
| --- | --- | --- |
| Reflective tools or workpieces | Shiny surfaces can reflect the beam so an intrusion goes undetected (optical short circuit) | Check reflection paths during commissioning; shield, angle, or reposition emitters and receivers |
| Robot or tool entering the field | Tool or workpiece passes through the sensing field in normal operation | Reroute, use a tunnel, or use properly designed **muting** |
| Blanking | Fixed or floating blanking masks parts of the field for passing objects | Blanking reduces detection capability and increases required distance; resolution and distance must be re-evaluated |
| Muting | Temporarily bypasses the field when a defined object passes | Use at least two independent muting sensors with a defined sequence and time limit; prevent a person from being mistaken for the object |
| Access from the side or over the top | A person can reach around the field | Guards at the sides, additional beams, or a horizontal plane |
| Gaps between field and hazard | Space where a person can stand undetected behind the field | Add presence sensing in that space, or use a restart interlock with reset outside the full hazard view |
| Cross-talk and interference | Adjacent curtains or scanner beams disturb each other | Use coding, spacing, or manufacturer interference features |
| Dirt, coolant, and sparks on lenses | Contamination reduces detection margin | Protective housings, covers, cleaning schedule, air purge |

#### Restart Interlock

A light curtain used as a trip device in a robot cell should not allow the robot to resume automatically when the person leaves the field if the person could still be in the hazardous area. A **restart interlock** forces a deliberate reset. The reset device must be located outside the hazardous area, with a good view of the whole area, so a person inside cannot be missed.

### Laser Scanners and Area Sensing

A safety laser scanner (a protective device using time-of-flight scanning, covered by IEC 61496-3) monitors a zone in a plane with configurable **protective fields** (which trigger a stop) and **warning fields** (which trigger a slow-down or alert).

| Use | How it helps in a tooling cell |
| --- | --- |
| Floor-level area protection | Detects a person entering the cell at a tool stand or an open side |
| Zone-dependent speed reduction | Warning field slows the robot, protective field stops it |
| Mobile or flexible cells | Can be repositioned with the cell, with fields stored as configurations |
| Speed and separation monitoring | The scanner supplies the person's position for protective separation distance calculation in collaborative applications |

Protective field size is calculated like a light curtain distance, plus supplements for measurement tolerance and reflection, taken from the manufacturer's data. For a horizontal detection plane the geometry cases in ISO 13855 apply, and the height of the plane determines whether a person can crawl under the field or step over it.

**Tooling-specific considerations**: shiny tool surfaces or workpieces entering the field at a low angle can influence detection, dust and chips can degrade performance, and scanner fields must account for a tool overhang that increases the zone to be monitored.

### Tooling Stations and Tool Changes

Tool changing is a recurring access scenario that deserves its own safeguarding concept.

| Scenario | Safeguarding approach |
| --- | --- |
| Automatic tool change in a closed cell | Tool racks inside the guarded space; changer interlocks prevent unlock while loaded or in motion |
| Tool rack outside the cell, robot reaches out | Opening protected by light curtain or tunnel, with muting if the tool passes through |
| Operator loads or exchanges tools at a station | Dedicated station with interlocked door or light curtain; robot held in a safe state or a separate zone |
| Manual tool change by maintenance | Robot stopped and locked out, stored energy released, tool stand with secure placement |
| Tool inspection or cleaning | Procedure with lockout and safe parking position |

Key design points:

- **Lock-state sensing and tool-present sensing** on the changer (refresher: a tool changer joins the robot-side master unit to the tool-side unit and passes air, power, and signals) are part of the safety logic if tool release or motion permission depends on them.
- **Safe parking position** for the robot during manual tool change, enforced by safe position monitoring or by a mechanical or sensor-verified condition.
- **Energy dissipation** of pneumatic and vacuum energy before a person handles the tool.
- **Tool storage hazard**: sharp or heavy tools need secure storage that prevents falls.

### Access Scenarios and Required Protection

| Scenario | Typical robot mode | Typical safeguard combination |
| --- | --- | --- |
| Normal production | Automatic | Fixed guards, interlocked doors, light curtains or scanners at openings |
| Operator loading or unloading | Automatic with a separate zone or paused cycle | Light curtain or door interlock on the loading station, restart interlock |
| Setup and program teaching | Manual reduced speed | Enabling device, speed limit, emergency stop at the pendant, restricted space limits |
| Tool change by operator | Stopped, safe state | Interlock, lockout of tool power, lock-state verification, energy release |
| Jam clearing | Stopped, safe state | Lockout, gripper manual release procedure, trapped-person provisions |
| Maintenance | Stopped, locked out | Lockout and tag-out, stored energy release, safe parking |
| Recovery after an emergency stop | Restart from a defined state | Reset outside the cell, state check of tool and workpiece |

### Safety Control Integration

```mermaid
flowchart LR
    LC["Light curtain OSSD pair"] --> SC["Safety controller or safety relay"]
    SCN["Laser scanner OSSD pair"] --> SC
    DOOR["Interlocked door switches and lock monitoring"] --> SC
    ES["Emergency stop devices"] --> SC
    EN["Enabling device"] --> SC
    TL["Tool changer lock-state and tool-present sensors"] --> SC
    SC --> RB["Robot safety inputs: protective stop and emergency stop"]
    SC --> TP["Tool power and valves: safe removal or defined safe state"]
    SC --> LK["Guard lock outputs"]
    SC --> RS["Reset logic: reset device outside cell"]
    RB --> RM["Robot motion stops"]
```

Integration principles:

- **Dual-channel wiring** from OSSDs and door switches to a safety controller with cross-monitoring and short-circuit detection.
- **Defined stop behavior**: guard open or light curtain break triggers a protective stop of the robot, and the tool's safe state (refresher: the condition the gripper or tool must reach on a stop or power loss, such as holding the load) is defined separately for the tool.
- **Tool-side safety outputs** (tool power removal, valve control) pass through the changer contacts, and a loss of the connection must result in a safe state.
- **Safe communication**: if safety signals travel over a fieldbus, a black-channel safety protocol is used (the safety layer assumes the network is untrusted and adds CRC, sequence counters, and time-outs).
- **External device monitoring**: contactors, valves, and guard locks have feedback contacts that the safety controller verifies.
- **Reliability level**: the safety function "stop on guard open" or "stop on light curtain break" is assigned a required level by the risk assessment and designed accordingly. Robot safety standards have traditionally expected control reliability at the level of PL d with Category 3 for core robot safety functions, subject to the risk assessment and the edition in use, so a Type 4 light curtain (typically PL e) does not by itself determine the overall level of the function, which is limited by the weakest subsystem and by the architecture.

(svg_diagram) Plan view of a robot cell with safeguards and tool envelope

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" font-family="sans-serif" font-size="13">
<title>(svg_diagram) Robot cell plan view with safeguards</title>
<rect x="10" y="10" width="760" height="360" fill="#fafafa" stroke="#999" />
<text x="20" y="32" font-weight="bold">(svg_diagram) Cell plan view: guards, light curtain, scanner, tool envelope</text>
<rect x="120" y="60" width="440" height="270" fill="none" stroke="#1d4ed8" stroke-width="3" />
<text x="130" y="82" font-size="12" fill="#1d4ed8">Fixed guard and fence line</text>
<circle cx="340" cy="195" r="95" fill="#fef9c3" stroke="#a16207" stroke-dasharray="6,4" />
<text x="285" y="150" font-size="11" fill="#a16207">Maximum space with tool</text>
<circle cx="340" cy="195" r="14" fill="#dbeafe" stroke="#1d4ed8" />
<text x="318" y="199" font-size="10">Robot</text>
<rect x="600" y="140" width="10" height="110" fill="#dc2626" />
<text x="618" y="190" font-size="12" fill="#dc2626">Light curtain</text>
<text x="618" y="206" font-size="11" fill="#dc2626">(opening)</text>
<line x1="560" y1="195" x2="600" y2="195" stroke="#000" stroke-width="2" />
<line x1="435" y1="320" x2="600" y2="320" stroke="#15803d" stroke-width="2" />
<text x="470" y="338" font-size="12" fill="#15803d">Safety distance S</text>
<line x1="435" y1="195" x2="435" y2="320" stroke="#15803d" stroke-dasharray="3,3" />
<rect x="150" y="270" width="90" height="40" fill="#ede9fe" stroke="#6d28d9" />
<text x="158" y="294" font-size="12">Tool rack</text>
<rect x="150" y="62" width="80" height="26" fill="#dcfce7" stroke="#15803d" />
<text x="156" y="80" font-size="11">Interlocked door</text>
<path d="M120,330 L120,370 L190,370 Z" fill="#fce7f3" stroke="#be185d" />
<text x="132" y="362" font-size="11" fill="#be185d">Scanner field</text>
<text x="590" y="60" font-size="12">Operator side</text>
<line x1="560" y1="105" x2="600" y2="105" stroke="#000" stroke-width="2" />
<text x="610" y="109" font-size="11">Reset device outside, full view</text>
</svg>

### Collaborative and Hybrid Cells

When a robot works near people without full guarding, the tool dominates the risk analysis:

| Mode (refresher) | How it works | Tooling considerations |
| --- | --- | --- |
| Speed and separation monitoring | Robot slows or stops as the separation distance to a person shrinks, calculated from the person's speed, the robot's stopping behavior, and uncertainty | Tool tip speed and tool length affect the protective separation distance |
| Power and force limiting | Contact is allowed with limits on force and pressure | Sharp tools, high grip forces, and heavy payloads often make this mode unsuitable without extra measures |
| Safety-rated monitored stop | Robot stops and holds while a person is in the zone | Tool must not create hazards in the stopped state, such as a held part or powered process |

Many cells combine a **guarded process zone** (hazardous tools behind fences or curtains) with a **collaborative handover zone** (low-force gripping, scanners for presence). Zone-based safety configurations switch between them based on robot position or mode.

### Validation and Maintenance

| Activity | Method | Acceptance |
| --- | --- | --- |
| Stopping time and distance | Measure with the real tool and payload, at maximum speed and worst-case pose, using a protective device trigger | Stopping distance and time at or below the values used in the safety distance calculation, with margin |
| Light curtain function | Test rod of the specified diameter moved through the field at several points | OSSDs switch off for every test position; the robot stops |
| Reflection check | Place reflective objects and tool surfaces near the field | No false clearing of the field |
| Safety distance verification | Measure installed distance, compare to calculation | Installed distance not less than calculated |
| Door interlock and lock | Open or attempt to open under all states; fault injection on one channel | Robot stops, lock holds until safe, single fault detected |
| Muting | Test sequences with and without the object, and with a person | Muting only with the correct object sequence; time-outs work |
| Restart interlock | Break field, clear field, observe | No restart without deliberate reset |
| Scanner fields | Walk test and test targets of defined reflectivity | Detection at required distances and heights |
| Tool change interlocks | Attempt unlock in unsafe states; lose lock-state signal | Unlock prevented; loss of signal leads to safe state |
| Periodic checks | Scheduled functional tests, cleaning, lens inspection, door wear checks | Recorded, with defined intervals from the safety documentation |

Whenever the **tool, payload, speed, workpiece, or layout** changes, recheck the stopping data, the safety distances, and the guard coverage.

### Documentation

- Risk assessment records for each access scenario and each tool.
- Safeguard selection rationale, safety distance calculations, and stopping time measurements.
- Safety function specifications and reliability calculations.
- Electrical drawings of safety circuits, including tool-side safety signals.
- Validation and periodic test records.
- Operating, setup, tool-change, and maintenance instructions, including lockout and energy release.
- Marking and signage at entry points and tool stations.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Using the robot's data-sheet stopping time without the actual tool and payload | Light curtain or fence too close to the hazard |
| Sizing the guarded area from the flange instead of the tool tip | Tool reaches outside the guarded space |
| Not recalculating distances after a tool or payload change | Previously adequate distance becomes inadequate |
| Reflective tools or workpieces near the sensing field | Undetected intrusion due to optical short circuit |
| Blanking or muting configured without re-evaluating detection capability and distance | Gaps where a person can enter undetected |
| Reset device located inside the cell or without a view of the whole area | Restart with a person inside |
| Interlocked door without guard locking where the robot stops slowly | Person reaches the hazard before it stops |
| Locked door with no escape release | Person trapped inside |
| Open sides or gaps allowing reach around the field | Access to the hazard bypassing the protective device |
| Ignoring tool change and jam clearing in the risk assessment | Unprotected access during the most common manual interventions |
| Assuming a Type 4 light curtain makes the whole function PL e | Overall level is limited by the weakest subsystem and architecture |
| Weak guard panels where ejection is possible | Fragments or workpieces pass through the guard |
| No periodic testing of protective devices | Undetected degradation |

### Conclusion

Cell safety with tooling comes from matching each hazard of the tool and process with a suitable safeguard, then placing and configuring that safeguard using the **actual** stopping behavior of the robot with the **actual** tool and payload. Fixed and interlocked guards address long-term and frequent access, light curtains and scanners address openings and zones, and procedures with lockout and energy release address maintenance, tool changes, and jam clearing. The numerical core is the safety distance relationship $S = K \cdot T + C$, whose stopping-time term moves with every change to the tool, so distances, guard coverage, and tool-change interlocks must be verified at commissioning and re-verified after changes. Standard editions, constants, and geometry cases should always be checked against the current published texts before a design is finalized.

### Related Topics

- ISO 13855 positioning of safeguards and ISO 13857 safety distances to prevent reach
- IEC 61496 family for electro-sensitive protective equipment
- ISO 14119 interlocking devices and ISO 14120 guards
- Muting and blanking design for light curtains
- Safety laser scanner field configuration and zone switching
- Speed and separation monitoring distance calculation with tooling
- Stopping time and distance measurement for robots with payload
- Lockout and tag-out and stored energy control for end-effectors
- Laser, welding, and process enclosure safety for robot tooling
- Safety controllers, OSSD wiring, and external device monitoring