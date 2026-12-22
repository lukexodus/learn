## Process Tools for Welding, Dispensing, Screwing and Painting


### Overview

**Process tools** are end effectors that do not merely hold a workpiece but **perform a value-adding manufacturing process on it**: joining (welding), material application (dispensing, painting), or fastening (screwing). Unlike grippers, they carry process energy and media (electric current, shielding gas, fluids, torque), and their performance is judged by **process quality** (weld penetration, bead geometry, coating thickness, joint preload) rather than by grip force.

Robots are well suited to these tasks because they deliver **repeatable path, speed, and orientation**, which are the main determinants of process consistency.

**Key Points**

- A process tool is a *system*: the tool body, its media supply (power, gas, fluid, air), its sensing, and its controller interface (I/O, fieldbus, or integrated process controller) must be designed together with the robot path.
- The robot controls **where and how fast**; the process controller controls **how much** (current, flow, torque). Coordinating these two layers is the central integration problem.
- Each process has a characteristic **tool center point (TCP)** definition, **orientation constraints** (work angle, travel angle, standoff), and **hazards** (arc flash, solvents, ignition sources, pinch).
- Cable and hose management, protective measures against the process environment, and tool maintenance (consumables) dominate lifecycle cost.

### Common Architecture of Process Tool Systems

```mermaid
flowchart LR
    PLC[Cell PLC / Robot Controller] -->|Start/Stop, Setpoints| PC[Process Controller]
    PC -->|Power / Pressure / Torque| T[Process Tool]
    MS[Media Supply: Power Source, Gas, Fluid, Air] --> PC
    T --> W[Workpiece]
    S[Process Sensors] --> PC
    S --> PLC
    PC -->|Status, Faults, Quality Data| PLC
    PLC -->|Path, Speed, Orientation| R[Robot Arm]
    R --> T
    DP[Dress Pack / Hose Package] --> T
    MS --> DP
```

#### Layers of Control

| Layer | Responsibility | Example |
| --- | --- | --- |
| **Motion** | Path, speed, orientation of the TCP | Linear weld seam at 8 mm/s |
| **Process** | Energy or material rate | Welding current, dispense pressure, screw torque |
| **Synchronization** | Starting and stopping the process relative to motion | Arc-on at seam start, flow tied to robot speed |
| **Supervision** | Monitoring and quality assurance | Weld data logging, torque-angle curves, film thickness checks |

#### Speed-Proportional Process Control

For material-application processes, the volume deposited per unit length must remain constant while the robot accelerates and decelerates. The commanded flow rate $Q$ should scale with TCP speed $v$:

$$Q = v \cdot A_{bead}$$

where $A_{bead}$ is the desired cross-sectional area of the deposited bead (dispensing) or the swath-based equivalent (coating). If $Q$ is not tied to $v$, corners and starts/stops will show excess or insufficient material. Many process controllers accept an analog or fieldbus speed signal from the robot for this purpose.

### Part 1: Welding Tools

#### Welding Processes Used with Robots

| Process | Principle | Typical Use | Notes |
| --- | --- | --- | --- |
| **GMAW / MIG/MAG** | Consumable wire electrode with shielding gas | Steel and aluminum fabrication, automotive structures | Most common robotic arc process; high deposition rate |
| **GTAW / TIG** | Non-consumable tungsten electrode, shielding gas, optional filler wire | Thin materials, stainless, aerospace, high quality | Slower; sensitive to standoff and contamination |
| **Resistance spot welding (RSW)** | Current through clamped sheets melts a localized nugget | Automotive body-in-white | Requires electrode force, current, and time control |
| **Laser welding** | Focused laser beam melts joint | High speed, narrow welds, low distortion | Requires safety enclosure and precise joint fit-up |
| **Friction stir welding (FSW)** | Rotating tool plasticizes material below melting | Aluminum, aerospace and rail | Very high process forces; needs stiff robot or dedicated machine |
| **Plasma arc / PAW** | Constricted arc | Specialized joining and cutting | Less common in general robotic cells |
| **Ultrasonic welding** | High-frequency vibration bonds materials | Plastics, battery tabs, wire harness | Anvil and horn tooling |

#### Arc Welding Torch (GMAW) Anatomy

- **Torch body and neck:** carries current, gas, and wire; the neck angle (commonly in the range of 22° to 45°) is chosen for joint accessibility.
- **Contact tip:** transfers current to the wire; a **wear item**.
- **Nozzle:** directs shielding gas; subject to spatter buildup.
- **Gas diffuser and insulator.**
- **Wire feeder:** push, push-pull, or integrated into the robot arm; hollow-wrist robots route the cable through the arm to avoid cable snag.
- **Collision sensor (breakaway clutch):** protects the torch by triggering an emergency stop on impact and re-seating after reset.
- **Cable package:** power cable, liner, gas hose, and cooling lines (for water-cooled torches).

**Cooling choice:** air-cooled torches are lighter and simpler, suited to lower duty cycles; water-cooled torches support higher currents and continuous duty. Exact ratings are manufacturer specific, so confirm amperage and duty-cycle ratings in the datasheet.

#### Key Geometric Parameters

| Parameter | Definition | Effect |
| --- | --- | --- |
| **Stick-out (CTWD)** | Distance from contact tip to workpiece | Affects current, penetration, and arc stability |
| **Work angle** | Angle of the torch relative to the joint plane (perpendicular to travel) | Affects penetration balance between plates |
| **Travel angle** | Tilt along travel direction (push vs. drag) | Affects bead shape and penetration |
| **Travel speed** | TCP speed along the seam | Affects heat input and bead size |

Heat input per unit length is a standard first-order indicator of weld thermal effect:

$$H = \frac{\eta \, V \, I}{v}$$

where $V$ is arc voltage, $I$ is current, $v$ is travel speed, and $\eta$ is the arc thermal efficiency (process-dependent, commonly in the range of roughly 0.6 to 0.9, depending on the process; consult welding standards or process data). Increasing $v$ reduces heat input and bead size; increasing $I$ raises both.

**Example:** $V = 24\ \text{V}$, $I = 200\ \text{A}$, $v = 8\ \text{mm/s}$, $\eta = 0.8$:

$$H = \frac{0.8 \times 24 \times 200}{8} = 480\ \text{J/mm} = 0.48\ \text{kJ/mm}$$

This is a nominal estimate; actual values require the welding procedure specification (WPS).

#### Welding Seam Tracking and Sensing

Fixture and part variation means the nominal path may not follow the actual seam. Common compensation methods:

| Method | Principle | Notes |
| --- | --- | --- |
| **Touch sensing** | Wire or nozzle contacts the part (low-voltage detection) to locate edges | Slow, used pre-weld to find offsets |
| **Through-arc tracking** | Arc current or voltage varies with standoff while weaving, used to steer | No extra sensor hardware; works with weaving, mainly fillet and groove joints |
| **Laser line scanners (laser vision)** | A laser stripe and camera measure joint geometry before or during welding | High accuracy; adaptive fill and gap tracking; requires protection from arc light and spatter |
| **Adaptive vision systems** | 2D/3D cameras locate seam start and path | Used for part-to-part variation and offline-programmed paths |

#### Resistance Spot Welding Gun

- **Servo gun:** electrode force and position are controlled by a servo motor, enabling accurate force, soft touchdown, and electrode wear compensation.
- **Pneumatic gun:** simpler and cheaper, with less controllable force profile.
- **Water cooling** of electrodes and transformer is required.
- **Electrode dressing:** electrodes need periodic tip dressing (milling) to restore geometry, usually scheduled by weld count; tip changers automate replacement.
- **Weld controller:** sets current, time, and force schedule; the nugget quality depends on all three.

Joule heating at the sheet interface follows:

$$Q = I^2 R t$$

where $I$ is current, $R$ is the effective resistance at the interface, and $t$ is weld time. Because $Q$ scales with $I^2$, small current errors have a large effect, so stable supply and good electrode condition are essential.

#### Welding Cell Considerations

- **Fume extraction** and ventilation, since welding generates hazardous fumes.
- **Arc flash and UV protection** with light-tight guarding and filtered viewing windows.
- **Spatter protection:** torch cleaning stations (reamer, nozzle cleaner, anti-spatter fluid), wire cutter, and covers for cables.
- **Electrical isolation:** insulate torch from the robot to prevent welding current flowing through robot bearings and electronics; use isolating flanges.
- **Positioners:** coordinated motion of the part (for example, two-axis tilt-and-rotate) helps keep the weld in the flat position and improves access.
- **Weld data monitoring:** log current, voltage, wire feed speed, and gas flow for traceability.

#### Welding Pseudocode Example

```python
# Illustrative arc-welding routine using a robot controller and process controller.
# Names and signals are generic; adapt to the specific controller and weld power source.

def weld_seam(robot, weldpower, seam, params):
    robot.move_joint(seam.approach)                      # free-space approach
    robot.move_linear(seam.start, speed="medium")        # stand-off positioning

    weldpower.set_gas(on=True, preflow_s=0.3)
    weldpower.start_arc(
        wire_speed=params.wire_speed,
        voltage=params.voltage,
        start_delay_s=params.arc_start_delay,
    )
    if not weldpower.wait_arc_established(timeout_s=1.0):
        weldpower.stop_arc()
        raise WeldError("Arc start failure")

    # Weld along the seam with constant travel speed.
    robot.move_linear(seam.end, speed=params.travel_speed,
                      monitor=weldpower.arc_ok)

    weldpower.crater_fill(duration_s=params.crater_time)  # fill crater at seam end
    weldpower.stop_arc(postflow_s=1.0)
    robot.move_linear(seam.retract, speed="medium")
```

### Part 2: Dispensing Tools

#### Applications

Dispensing deposits a controlled quantity of **adhesive, sealant, gasket compound, thermal paste, lubricant, or potting material** at defined positions or along paths.

#### Dispense Technologies

| Technology | Principle | Typical Material | Notes |
| --- | --- | --- | --- |
| **Time-pressure** | Air pressure applied to a syringe or cartridge for a set time | Low-to-medium viscosity fluids | Simple, low cost; accuracy depends on viscosity and fill level |
| **Positive displacement (auger/screw)** | Rotating screw meters a fixed volume per revolution | Pastes, filled materials | Good volumetric accuracy, abrasive-fluid wear |
| **Progressive cavity (rotor/stator)** | Rotor displaces fluid in sealed cavities | Viscous and filled adhesives | Continuous flow, handles abrasives |
| **Piston / gear pump metering** | Piston or gear delivers fixed volume | Sealants, adhesives | High accuracy, closed-loop flow |
| **Jetting (piezo or pneumatic)** | Rapid valve or plunger ejects droplets without contact | Low-viscosity fluids, underfill, electronics | High speed, non-contact, small dots |
| **Two-component (2K) mixing** | Metering and static or dynamic mixing of resin and hardener | Epoxies, polyurethanes, silicones | Ratio control critical; pot life limits idle time |
| **Spray / swirl / slot-die dispensing** | Atomized or patterned application | Sealers, hot-melt, coatings | Wider coverage; overlaps with coating |

#### Bead Geometry and Flow Calculation

For a bead of cross-sectional area $A_{bead}$ applied at robot TCP speed $v$:

$$Q = A_{bead} \cdot v$$

**Example:** a round bead with diameter $d = 3\ \text{mm}$ at $v = 200\ \text{mm/s}$:

$$A_{bead} = \frac{\pi d^2}{4} = 7.07\ \text{mm}^2, \qquad Q = 7.07 \times 200 = 1414\ \text{mm}^3/\text{s} \approx 1.41\ \text{mL/s}$$

This calculation ignores material swell, spreading after deposition, and compressibility of the fluid and hoses; empirical tuning is typically required.

#### Fluid Behavior Considerations

- **Viscosity** varies with temperature and shear rate; many adhesives are **shear-thinning**, so flow is not simply proportional to pressure. Temperature-controlled lines and tools (heated cartridges, hoses) stabilize viscosity.
- **Compressibility and hose compliance** cause start-up lag and tail (string) at the end of a bead. Mitigations: suck-back valves, shut-off at the nozzle, short hose runs, and anticipation (open the valve slightly before the robot reaches the start point, close it slightly before the end).
- **Pot life and curing:** reactive materials (2K, moisture-cure) can cure inside the mixer and nozzle during idle periods; programs should purge periodically.
- **Air entrapment:** bubbles produce voids and inconsistent flow; use degassed material, bubble-free cartridge changes, and vacuum feed systems where needed.

#### Dispensing Tool Anatomy

- **Dispense valve/head** (needle, swirl nozzle, flat-bead nozzle, jet valve)
- **Material supply** (cartridge, pail pump, drum pump, or bulk system)
- **Metering unit** (pump or volumetric meter)
- **Heated hoses and tool bodies** where needed
- **Mixer** (static or dynamic) for 2K systems
- **Flow and pressure sensors**
- **Vision inspection** (optional, bead presence and width checks)
- **Nozzle cleaning and purge station**

#### Process Control Strategies

| Strategy | Description |
| --- | --- |
| **Open-loop** | Fixed pressure and time; simple but sensitive to disturbances |
| **Closed-loop flow control** | Flow sensor adjusts pump output to hold $Q$ at setpoint |
| **Speed-synchronized dispensing** | Robot sends speed signal; controller scales flow proportionally |
| **Vision-guided** | Camera locates part or verifies bead; path is corrected or the bead is inspected |

#### Dispensing Pseudocode Example

```python
# Illustrative speed-synchronized bead application.

def apply_bead(robot, dispenser, path, bead_cfg):
    robot.move_joint(path.approach)
    robot.move_linear(path.start, speed="medium")

    # Open slightly early to compensate for hydraulic lag.
    dispenser.set_flow_mode("speed_proportional", gain=bead_cfg.flow_per_mm_s)
    dispenser.open(lead_time_s=bead_cfg.open_lead)

    robot.move_path(path.points, speed=bead_cfg.speed,
                    monitor=dispenser.flow_ok)

    # Close slightly early, then retract with suck-back to avoid strings.
    dispenser.close(lead_time_s=bead_cfg.close_lead)
    dispenser.suck_back(bead_cfg.suckback_volume)
    robot.move_linear(path.retract, speed="medium")
```

#### Dispensing Quality and Inspection

- **Bead presence and continuity** (camera, optical sensor)
- **Bead width and height** (2D vision, laser profilometry)
- **Volume verification** (flow integration or weighing in a calibration cup)
- **Placement accuracy** (relative to part features)

### Part 3: Screwdriving Tools

#### Applications

Automated screwdriving provides **consistent preload** and **traceable fastening** for assembly of electronics, automotive components, appliances, and structures.

#### Screwdriving Tool Types

| Type | Description | Notes |
| --- | --- | --- |
| **Electric nutrunner / screwdriver (servo/BLDC)** | Brushless motor with torque and angle control | Most common; precise, programmable, with data output |
| **Pneumatic screwdriver** | Air motor with clutch | Simple and cheap; limited feedback and accuracy |
| **Robot-integrated tool with screw feeder** | Feeder supplies screws through a tube or a blow-feed system | High throughput; requires screw presentation reliability |
| **Pick-and-drive (vacuum bit or magnetic bit)** | Tool picks the screw from a presenter and drives | Flexible, slower than blow-feed |
| **Compliant spindle (Z-compensator)** | Spring or pneumatic unit absorbs axial misalignment and sets axial force | Prevents cross-threading and over-pressing |

#### Torque, Preload, and the Torque–Tension Relationship

The fundamental relationship between tightening torque $T$ and bolt preload $F_i$ is commonly approximated by:

$$T = K \cdot F_i \cdot d$$

where $d$ is the nominal diameter and $K$ is the **nut factor**, an empirical coefficient that depends on friction, thread geometry, and surface condition (often in the range 0.15 to 0.25 for typical dry steel fasteners; verify for the actual joint). Because most of the torque goes to overcoming friction, small friction variations cause large preload scatter.

**Example:** M5 screw ($d = 5\ \text{mm}$), target preload $F_i = 5\ \text{kN}$, $K = 0.2$:

$$T = 0.2 \times 5000 \times 0.005 = 5.0\ \text{N·m}$$

Practical joint specifications should come from fastener standards and the product design; this calculation is only an estimate.

#### Fastening Strategies

| Strategy | Description | Typical Use |
| --- | --- | --- |
| **Torque control** | Tighten to a target torque | General assembly; simple |
| **Torque + angle control** | Seat to a threshold torque, then rotate a set angle | More consistent preload; common in safety-critical joints |
| **Yield-point control** | Stop when the torque-angle slope drops (yielding) | High-precision preload; specialized applications |
| **Angle monitoring window** | Accept only if final angle lies within limits | Detect cross-threading, missing parts, stripped threads |
| **Self-tapping/thread-forming control** | Control run-down torque profile through forming | Plastics and sheet metal |

#### Torque–Angle Signature Analysis

The torque-versus-angle curve during run-down provides diagnostic information:

| Observation | Possible Cause |
| --- | --- |
| Torque rises too early | Cross-threading, wrong screw, debris |
| Torque never reaches threshold | Stripped thread, missing component, oversized hole |
| Excess angle at final torque | Soft joint, gasket creep, missing washer |
| Sudden drop after peak | Screw head or thread failure |
| Abnormal friction prior to seating | Contaminated threads, damaged screw |

Systems record **OK/NOK results with torque, angle, and time** per fastening for traceability.

#### Screwdriving Tool Architecture

- **Spindle** (BLDC motor, gearbox, torque transducer, angle encoder)
- **Bit and bit holder** (magnetic or vacuum retention)
- **Screw feed system** (blow feed tube, vibratory bowl, or presenter)
- **Axial compliance unit** with force sensing
- **Presence and depth sensors**
- **Tool controller** with fieldbus connectivity and parameter sets (programs)

#### Reaction Torque

Tightening produces reaction torque on the robot flange equal to the applied torque. For high-torque tools, the robot or a **reaction arm** must carry this load without excessive deflection; verify against the robot wrist torque rating and the changer rating (if a tool changer is used). Use torque limits and compliance to protect the arm.

#### Screwdriving Challenges and Mitigations

| Challenge | Mitigation |
| --- | --- |
| Hole position errors | Vision guidance, compliance spindle, chamfered lead-in, search routine |
| Screw misfeeds | Presence sensing, jam clearing, feeder maintenance |
| Cross-threading | Slow initial rotation, axial force control, reverse-then-forward start (thread finding) |
| Bit wear | Scheduled replacement by count |
| Process variation (friction, coating) | Torque-angle monitoring, nut factor characterization |
| Cycle time | Parallel feeding, multiple spindles, optimized path |

#### Screwdriving Pseudocode Example

```python
# Illustrative robotic screwdriving sequence with thread-finding and result evaluation.

def drive_screw(robot, driver, hole, program):
    driver.feed_screw()                                   # blow-feed or pick from presenter
    if not driver.screw_present():
        raise FastenError("No screw at bit")

    robot.move_linear(hole.approach, speed="medium")
    robot.move_linear(hole.contact, speed="slow",
                      axial_force_n=program.axial_force)  # compliant contact

    # Thread finding: slow reverse spin to drop into the thread start.
    driver.run(direction="reverse", speed_rpm=program.find_speed, turns=0.5)
    driver.run(direction="forward", speed_rpm=program.start_speed)

    result = driver.tighten(
        mode="torque_angle",
        snug_torque_nm=program.snug_torque,
        final_angle_deg=program.angle,
        torque_window=(program.torque_min, program.torque_max),
        angle_window=(program.angle_min, program.angle_max),
        timeout_s=program.timeout,
    )

    robot.move_linear(hole.retract, speed="medium")

    log_fastening(hole.id, result.torque, result.angle, result.status)
    if result.status != "OK":
        raise FastenError(f"Fastening NOK at hole {hole.id}")
```

### Part 4: Painting and Coating Tools

#### Applications

Robotic painting delivers **uniform film thickness**, high **transfer efficiency**, and reduced operator exposure to solvents and overspray. It is used in automotive finishing, appliances, furniture, aerospace, and general industrial coating.

#### Applicator Types

| Applicator | Principle | Typical Use | Notes |
| --- | --- | --- | --- |
| **Air spray gun (conventional)** | Compressed air atomizes paint | General finishing | Lower transfer efficiency |
| **HVLP (high volume, low pressure)** | Higher air volume at lower pressure | Fine finishing, wood, auto refinish | Better transfer efficiency than conventional air |
| **Airless spray** | Fluid pressure forces paint through a small orifice | Heavy coatings, large surfaces | High flow, coarser atomization |
| **Air-assisted airless** | Combines airless fluid pressure and atomizing air | Industrial coatings | Balanced finish and flow |
| **Electrostatic spray** | Charged paint droplets are attracted to a grounded part | General industrial, metal parts | Improved transfer efficiency and wrap-around |
| **Rotary bell atomizer** | High-speed rotating cup (often tens of thousands of rpm) throws paint off its edge, shaped by air, with electrostatic charging | Automotive body painting | High transfer efficiency and fine atomization |
| **Powder coating guns** | Electrostatically charged powder | Metal parts | Needs cure oven; recoverable overspray |
| **Dip/flow/roller applicators** | Non-spray application | Special cases | Less common in robotic cells |

#### Rotary Atomizer (Bell Cup) System

- **Bell cup:** the spinning atomizing element.
- **Turbine:** air-bearing, high-speed motor.
- **Shaping air:** controls spray pattern width.
- **Electrostatic high-voltage system:** charges the paint (direct or external charging); high voltage with safety interlocks.
- **Color changer and paint delivery:** manifolds that switch colors with minimal waste and flushing.
- **Metering pump or regulator:** controls paint flow.

#### Film Thickness Model

A first-order estimate of dry film thickness (DFT) from applied paint:

$$DFT = \frac{Q \cdot \eta_T \cdot VS}{v \cdot W}$$

where $Q$ is volumetric paint flow, $\eta_T$ is transfer efficiency, $VS$ is the volume solids fraction of the paint, $v$ is the robot TCP speed, and $W$ is the effective spray swath width (units must be consistent). Overlapping passes increase coverage; the pass spacing (index) relative to swath width controls uniformity.

**Example:** $Q = 300\ \text{mL/min} = 5000\ \text{mm}^3/\text{s}$, $\eta_T = 0.7$, $VS = 0.5$, $v = 500\ \text{mm/s}$, $W = 200\ \text{mm}$:

$$DFT = \frac{5000 \times 0.7 \times 0.5}{500 \times 200} = 0.0175\ \text{mm} = 17.5\ \mu\text{m}$$

This is a simplified single-pass estimate. Actual coating build depends on overlap, geometry, droplet behavior, flash-off, and cure, so practical values require calibration (test panels and thickness gauges).

#### Path Planning Principles for Painting

- **Constant standoff and orientation:** keep the applicator at a consistent distance and near-normal to the surface; thickness varies with distance and angle.
- **Constant speed on the surface:** speed changes alter film thickness; use run-in and run-out zones so trigger on/off occurs at constant speed.
- **Pass overlap:** typically 40–60% overlap of the spray pattern is used to even out the film [Inference]: the best value depends on the applicator and the spray pattern profile.
- **Edge and corner strategies:** reduce flow or speed on convex edges (thicker buildup) and use more passes in recesses where the spray is shadowed (Faraday cage effect in electrostatic painting).
- **Trigger timing:** the trigger should open before the part entry and close after exit, so no starts and stops occur on the part itself.
- **Offline programming and simulation:** film-build simulation tools estimate thickness distribution and optimize paths before the actual coating.
- **Conveyor tracking:** robots paint moving bodies by synchronizing the TCP to the conveyor encoder.

#### Paint Cell Considerations

- **Explosion protection:** solvent-borne paint creates flammable vapors, so robots and equipment in the spray zone require **explosion-protected designs** (for example, purged and pressurized housings, intrinsically safe devices) and compliance with ATEX/IECEx or NFPA/NEC hazardous-location requirements as applicable.
- **Ventilation and booth airflow:** controlled downdraft carries overspray to filtration.
- **Robot covers and protective suits:** disposable or washable covers keep paint off the arm.
- **Cleaning and color change stations:** flush and purge to prevent contamination and reduce paint waste.
- **High-voltage safety:** electrostatic systems need grounding, interlocks, and personnel safeguards.
- **Environmental controls:** temperature and humidity affect viscosity, drying, and finish quality.
- **Waste and emission control:** VOC capture and abatement, per local regulation.

#### Painting Pseudocode Example

```python
# Illustrative painting pass with trigger-on before the part and trigger-off after it.

def spray_pass(robot, applicator, pass_path, cfg):
    robot.move_joint(pass_path.approach)
    robot.move_linear(pass_path.run_in_start, speed=cfg.speed)

    applicator.set_parameters(flow=cfg.flow_ml_min,
                              shaping_air=cfg.shaping_air,
                              hv_kv=cfg.high_voltage_kv)

    # Trigger on at the run-in point, before the surface starts.
    applicator.trigger_on()
    robot.move_path(pass_path.surface_points, speed=cfg.speed)

    # Trigger off after passing the surface, at constant speed.
    robot.move_linear(pass_path.run_out_end, speed=cfg.speed)
    applicator.trigger_off()
```

### Cross-Cutting Integration Topics

#### TCP Definition and Calibration

Each process tool needs an accurate **tool center point** and orientation:

| Process | TCP Typical Location |
| --- | --- |
| Arc welding | Wire tip (or defined stick-out point) |
| Spot welding | Midpoint between electrode tips |
| Dispensing | Nozzle tip (plus standoff) |
| Screwdriving | Bit tip, aligned with screw axis |
| Painting | Atomizer face or a virtual point at the target standoff |

Errors in the TCP translate directly into path errors, particularly for orientation changes. Calibrate after collisions, tool changes, or tool wear (for example, wire bend, nozzle replacement).

#### Cable, Hose, and Dress Pack Management

- Use **hollow-wrist robots** or dress packs that allow free wrist rotation without kinking.
- Respect minimum bend radii of cables and hoses; avoid sharp bends in paint, adhesive, and gas lines.
- Provide strain relief at the tool and a controlled slack loop at the arm.
- Separate high-voltage, power, and signal lines to limit interference.
- Keep fluid hoses short to reduce pressure drop, lag, and material waste.

#### Collision Protection

- **Breakaway clutches** (torch and gun crash protection) that open a safety circuit on impact.
- **Compliance units** for screwdriving and part-contact tools.
- **Force/torque or torque-limit monitoring** at joints for cobots.

#### Process Data and Traceability

| Process | Data to Record |
| --- | --- |
| Welding | Current, voltage, wire speed, gas flow, travel speed, arc-on time |
| Spot welding | Current, time, force, electrode wear counter |
| Dispensing | Flow, pressure, bead dimensions, volume per part, material lot |
| Screwdriving | Torque, angle, time, OK/NOK, screw position ID |
| Painting | Flow, atomizer speed, high voltage, booth conditions, film thickness checks |

Recording per-part data supports quality audits, root-cause analysis, and predictive maintenance.

#### Comparison of the Four Process Families

| Aspect | Welding | Dispensing | Screwing | Painting |
| --- | --- | --- | --- | --- |
| Main controlled variable | Heat input (I, V, speed) | Volume per length | Torque, angle | Film thickness |
| Typical process controller | Weld power source | Metering pump/controller | Spindle controller | Paint pump and atomizer controller |
| Path requirement | Seam following, torch angles | Constant speed, precise bead path | Hole location, axial approach | Constant standoff and speed, overlap |
| Key sensor | Seam tracker, arc monitor | Flow, vision | Torque/angle, presence | Film gauge, flow |
| Consumables | Wire, tips, nozzles, gas | Nozzles, mixers, cartridges | Bits, screws | Paint, bell cups, filters |
| Main hazards | Arc, fume, heat, spatter | Chemical exposure, curing in lines | Pinch, reaction torque | Fire/explosion, solvent, high voltage |
| Typical failure | Poor fusion, porosity | Gaps, strings, voids | Cross-thread, stripping | Runs, orange peel, thin spots |

### Safety and Standards

- **Robot safety:** ISO 10218-1/-2 and ISO/TS 15066 for collaborative operation (verify current editions). Process hazards frequently prevent collaborative operation of welding, painting, and some dispensing tools without additional risk reduction.
- **Safety-related control:** ISO 13849-1 or IEC 62061 for safety functions (for example, guard interlocks, emergency stop, safe torque off).
- **Arc welding:** guarding against arc radiation, fumes, and electrical hazards; applicable welding safety standards (for example, ISO 17916 and related welding safety standards in some regions; verify applicability).
- **Paint cells:** explosive atmosphere regulations such as ATEX/IECEx, and national codes (for example NFPA 33 in the US), plus VOC emission limits.
- **Chemicals:** safety data sheets (SDS), ventilation, and personal protective equipment for adhesives, sealants, and solvents.
- **Screwdriving:** pinch points at bit and part, reaction torque, and tool-drop considerations.
- **Behavior disclaimer:** process parameters, ratings, and hazard classifications vary by materials, tools, and jurisdiction, and must be validated through the cell risk assessment and process qualification.

### Selection and Integration Procedure

1. **Define the process requirement:** material, joint or surface geometry, quality targets, cycle time, and annual volume.
2. **Select process technology:** for example MIG versus laser welding, jet versus auger dispensing, nutrunner torque class, rotary atomizer versus air spray.
3. **Size the tool and media supply:** current rating, flow range, torque range, paint pressure and flow, and utility capacities.
4. **Check robot capability:** payload (including cables, hoses, and reaction forces), reach, wrist type, repeatability, and path speed accuracy.
5. **Define sensing and adaptivity:** seam tracking, vision, force compliance, and in-process monitoring.
6. **Design the dress pack, protection, and consumable maintenance:** covers, cleaning stations, tip changers.
7. **Integrate controls:** fieldbus interface, start/stop handshakes, speed synchronization, and fault handling.
8. **Plan safety:** guarding, interlocks, ventilation, explosion protection, and ergonomics for maintenance.
9. **Commission and qualify:** run sample parts, destructive and non-destructive tests, thickness or bead measurements, and torque audits.
10. **Establish maintenance and calibration schedules:** consumables, TCP, sensors, and process verification.

### Common Failure Modes and Mitigations

| Process | Failure | Likely Cause | Mitigation |
| --- | --- | --- | --- |
| Welding | Porosity | Gas flow loss, contamination, drafts | Check gas lines and nozzle, clean parts, shield from drafts |
| Welding | Lack of fusion or inconsistent bead | TCP error, wrong stick-out, worn contact tip | Recalibrate TCP, enforce tip change intervals, seam tracking |
| Spot welding | Weak or expulsion welds | Worn electrodes, force or current error | Tip dressing, servo force control, weld monitoring |
| Dispensing | Stringing or tailing | Hose compliance, no suck-back | Shut-off at nozzle, suck-back, shorter hoses |
| Dispensing | Voids or gaps | Air in material, clogged nozzle, speed mismatch | Degassing, purge, speed-synchronized flow |
| Screwing | Cross-threading | Misalignment, no thread finding | Compliance, vision, reverse-start thread finding |
| Screwing | Under/over-torque | Friction variation, tool calibration drift | Torque-angle windows, regular transducer calibration |
| Painting | Runs and sags | Too much paint, low speed, wrong standoff | Adjust flow and speed, verify standoff and viscosity |
| Painting | Thin or dry spots | Shadowed areas, insufficient overlap | Add passes, adjust orientation, simulate film build |

### Example Application Scenarios

**Example 1: Automotive body shop**

Servo spot-welding guns with automatic tip dressers join body panels, while arc-welding robots with laser seam tracking weld structural parts. Weld controllers log every weld for quality traceability.

**Example 2: Windshield and sealant application**

A robot with a heated, speed-synchronized dispensing head applies a continuous adhesive bead on a glass perimeter. Vision verifies bead continuity and width, and a nozzle cleaner purges at defined intervals.

**Example 3: Electronics enclosure assembly**

A collaborative robot with a compact electric screwdriver and blow-feed screw system fastens enclosure screws. Torque-angle windows catch cross-threading and missing parts, and results are written to the production database.

**Example 4: Painted appliance panels**

Rotary bell atomizers on explosion-protected robots coat panels on a conveyor with line tracking. Offline simulation sets the pass pattern, and film-thickness measurements on test panels tune flow and speed.

### Conclusion

Welding, dispensing, screwing, and painting tools turn a robot into a **process executor** whose output quality depends on coordinating motion with a process controller: constant speed and standoff, correct geometry and orientation, and tightly managed energy or material flow. Success relies on matching the process technology to the product, defining the TCP correctly, managing cables, hoses, and consumables, adding sensing and in-process monitoring, and designing the cell around the process hazards. Specific parameters and ratings vary by equipment and material, so process qualification and cell risk assessment are essential.

**Related Topics**

- Tool Center Point (TCP) Calibration
- Weld Seam Tracking and Adaptive Welding
- Offline Programming and Process Simulation
- Compliance Devices and Axial Compensation
- Fieldbus Integration for Process Controllers
- Machine Vision for Process Inspection
- Explosion-Protected Robots and Hazardous-Location Design
- Process Monitoring, Traceability, and Quality Analytics
- Cobot Process Applications and Collaborative Safety