## Stored Energy and Machine Hazards


### Overview

Stored energy is hazardous energy that remains in a machine, circuit, or process after the primary power source has been switched off or isolated. Machine hazards are the broader set of mechanical, electrical, fluid-power, thermal, and process hazards that can injure people interacting with automated equipment. In PLC-controlled systems, the two topics are tightly linked: a PLC can command outputs to zero, but it cannot remove energy already trapped in a capacitor, an accumulator, a compressed spring, a raised load, or a spinning rotor.

The core principle is that **"off" in the control system does not mean "zero energy" in the machine.** A safe work condition is reached by physically isolating every energy source, dissipating or restraining all stored energy, and verifying the result with measurement or a functional check.

**Key Points**

- Stored energy persists after isolation and is a leading cause of unexpected injury during servicing.
- Each form of energy (electrical, pneumatic, hydraulic, gravitational, kinetic, spring, thermal, chemical) needs its own release, restraint, and verification method.
- Control-system states (PLC output off, E-stop pressed, safety relay tripped) do not release stored energy.
- Machine hazards are managed through risk assessment, a hierarchy of controls, safeguarding, and safety-rated control functions.
- Standards, editions, wait times, and numerical limits vary by jurisdiction and equipment, so always follow the manufacturer's documentation and the governing local standard.

### Regulatory and Standards Framework

| Standard | Scope | Relevance |
| --- | --- | --- |
| OSHA 29 CFR 1910.147 | Control of hazardous energy (lockout/tagout) | Requires stored or residual energy to be relieved, disconnected, restrained, or otherwise rendered safe |
| OSHA 29 CFR 1910.212 | General machine guarding requirements | Guarding of points of operation, rotating parts, and flying chips |
| NFPA 70E, Article 120 | Electrically safe work condition | Capacitor discharge, grounding, and verification of absence of voltage |
| NFPA 79 | Electrical standard for industrial machinery | Discharge of stored energy, capacitor warnings, disconnect requirements |
| IEC 60204-1 | Electrical equipment of machines | Discharge of residual voltage (a commonly cited criterion is falling below 60 V within 5 s for accessible parts after disconnection, with warnings where longer) |
| ISO 12100 | Safety of machinery: general principles for design and risk assessment | Hazard identification and risk reduction methodology |
| ISO 14118 | Prevention of unexpected start-up | Isolation and energy dissipation requirements |
| ISO 13849-1 and IEC 62061 | Safety-related control functions | Performance Level (PL) and Safety Integrity Level (SIL) |
| ISO 14119 and ISO 14120 | Interlocking devices and guards | Guard design and interlock selection |
| ANSI B11.0 and B11.19 | Machine tool safety and safeguarding | Risk assessment and safeguarding performance |
| ISO 4414 and ISO 4413 | Pneumatic and hydraulic fluid power safety | Pressure relief, accumulators, trapped pressure |
| ANSI/ASSE Z244.1 | Control of hazardous energy | Lockout, tagout, and alternative methods |

[Inference: specific clause numbers and numerical criteria differ between editions and regions; verify against the adopted edition before applying any value.]

### Core Terminology

| Term | Definition |
| --- | --- |
| Stored (residual) energy | Energy that remains in a system after the supply has been disconnected |
| Hazardous energy | Any electrical, mechanical, hydraulic, pneumatic, chemical, thermal, or other energy that can cause injury |
| Zero energy state | Condition in which all hazardous energy has been isolated, dissipated, or restrained and verified |
| Energy isolating device | Mechanical device that physically prevents transmission or release of energy |
| Dissipation | Controlled release of stored energy to a safe state (for example, bleeding pressure, discharging a capacitor) |
| Restraint | Mechanical blocking of stored energy that cannot be dissipated (for example, pinning a raised load) |
| Reaccumulation | Gradual rebuilding of energy after isolation (for example, a leaking valve repressurizing a line) |
| Point of operation | The area of a machine where material is positioned and work is performed |
| Nip point (pinch point) | A location where a body part can be drawn between moving parts |
| Safeguard | Guard or protective device that reduces risk from a hazard |
| Interlock | Device that prevents hazardous machine function when a guard is open |
| Safe Torque Off (STO) | Drive safety function that removes torque-producing energy from a motor |
| Performance Level (PL) | Discrete level (a to e) expressing the reliability of a safety function under ISO 13849-1 |

### Taxonomy of Stored Energy

```mermaid
flowchart TD
    A["Stored Energy in Machines"] --> B["Electrical"]
    A --> C["Fluid Power"]
    A --> D["Mechanical"]
    A --> E["Thermal and Chemical"]
    B --> B1["Capacitors and DC bus"]
    B --> B2["Batteries and UPS"]
    B --> B3["Inductors and motor back-EMF"]
    B --> B4["Static charge"]
    C --> C1["Pneumatic: trapped air, receivers"]
    C --> C2["Hydraulic: accumulators, pressurized lines"]
    D --> D1["Gravity: raised loads, vertical axes"]
    D --> D2["Spring: compressed or tensioned"]
    D --> D3["Kinetic: flywheels, coasting rotors"]
    E --> E1["Hot surfaces and fluids"]
    E --> E2["Reactive or flammable materials"]
```

### Electrical Stored Energy

**Capacitors and DC bus.** Variable frequency drives (VFDs), servo drives, switching power supplies, and some PLC power modules contain capacitors that retain charge after the AC feed is removed. A bleeder resistor normally discharges the bus, but it can fail, leaving a dangerous voltage for far longer than the nominal time.

Energy stored in a capacitor:

$$E = \tfrac{1}{2} C V^2$$

Discharge through a resistance $R$ follows an exponential decay:

$$V(t) = V_0 \, e^{-t/(RC)}$$

Time to reach a safe voltage $V_{safe}$:

$$t = RC \ln\left(\frac{V_0}{V_{safe}}\right)$$

**Example (illustrative values only, not from any specific product):** A drive bus has $C = 2\ \text{mF}$, $V_0 = 680$ V, and a bleeder $R = 60\ \text{k}\Omega$. Target: $V_{safe} = 50$ V.

- $RC = 60{,}000 \times 0.002 = 120$ s
- $t = 120 \times \ln(680/50) = 120 \times 2.61 \approx 313$ s, about 5.2 minutes
- $E = 0.5 \times 0.002 \times 680^2 \approx 462$ J

**Output**

```text
Capacitor discharge check (example)
V0 = 680 V, C = 2 mF, R = 60 kOhm
Time constant RC      = 120 s
Time to reach 50 V    = 313 s (5.2 min)
Initial stored energy = 462 J
```

**Key Points**

- Manufacturers publish required wait times, typically printed on the drive label and in the manual. Use them as a minimum, then **measure** at the DC bus terminals before touching.
- A failed bleeder, a blown fuse in the discharge path, or a damaged module can invalidate the nominal discharge time.
- Never assume a time-based discharge is complete if the display is dark. Indicator lamps and displays may be off while the bus remains charged.
- Use a meter rated for the bus voltage and category, and follow the live-dead-live testing method.

**Batteries, UPS, and backup supplies.** Batteries and UPS units remain energized when the AC input is removed. A UPS can back-feed a panel through its output. Isolate and lock the UPS output and battery isolator, and verify at the terminals.

**Back-EMF and regeneration.** A motor that is turned by the load or by hand acts as a generator. Permanent magnet motors and servo motors can present voltage at their terminals even when the drive is isolated. Restrain shaft rotation for tasks that expose motor leads.

**Inductive energy.** Coils, solenoids, and motor windings store energy in a magnetic field:

$$E = \tfrac{1}{2} L I^2$$

Opening an inductive circuit can produce a voltage spike (flyback). Output modules and relay coils usually include suppression, but troubleshooting on live inductive loads can still create transients.

**Static charge.** Conveyor belts, plastic film, powders, and fluid flow can accumulate static charge. Bonding and grounding reduce risk, and in classified (hazardous) locations static discharge is an ignition source.

**Capacitors in other panel components.** Power factor correction capacitors, EMI filters on drive inputs, long cable runs, and surge suppressors can all retain charge. Verify by measurement.

### Pneumatic Stored Energy

Compressed air stores energy in cylinders, tubing, manifolds, and air receivers. Cutting off the supply does not necessarily exhaust the downstream circuit. Check valves, closed-center valves, and blocked exhaust ports can trap pressure and hold an actuator extended or loaded.

Approximate stored energy of an ideal gas expanding isothermally from pressure $P_1$ to atmospheric pressure $P_0$ in volume $V$:

$$E \approx P_1 V \ln\left(\frac{P_1}{P_0}\right)$$

**Example (illustrative):** A 10 L (0.010 m³) receiver at 7 bar absolute (700 kPa) venting to 1 bar absolute (100 kPa):

- $E \approx 700{,}000 \times 0.010 \times \ln(7) = 7{,}000 \times 1.946 \approx 13{,}600$ J

An ideal-gas isothermal model overstates or understates actual energy depending on how quickly the gas expands, so use it only for order-of-magnitude reasoning.

**Control measures**

- Install lockable pneumatic isolation valves with a built-in downstream exhaust (lockable shut-off and dump valve).
- Exhaust each isolated branch, and confirm with a pressure gauge reading zero.
- Cycle control valves to the exhaust position where the procedure permits, and make sure a cylinder holding a load is mechanically supported first.
- Fit pressure gauges at the point of isolation so verification does not rely on assumption.
- Use dual-channel, monitored safety exhaust valves where a safety function requires them.
- Be aware of **reaccumulation** from leaking valves, and re-check the pressure state during long jobs.
- Secure hoses against whip if a fitting is disconnected under residual pressure.

### Hydraulic Stored Energy

Hydraulic systems store energy in accumulators, pressurized lines, and loaded cylinders. Hydraulic fluid is nearly incompressible, so even small volumes at high pressure release energy violently, and a pinhole leak can inject fluid through skin.

**Accumulators** hold fluid under pressure using a gas precharge (bladder, piston, or diaphragm type). Isolating the pump does not relieve the accumulator. Systems should have an automatic bleed-down or a manually operated, lockable relief valve, and the accumulator gas precharge itself represents stored energy that must be handled per the manufacturer's procedure.

**Control measures**

- Use lockable isolation and bleed valves; confirm gauge readings fall to zero.
- Discharge accumulators following the manufacturer's procedure before opening any line.
- Lower or support loads with mechanical blocks, since a cylinder holding a load may hold pressure.
- Never loosen fittings or hoses on a pressurized system, and never use hands to check for leaks (use cardboard or a suitable tool).
- Treat any hydraulic injection injury as a medical emergency.
- Allow hot fluid to cool, since thermal expansion can re-pressurize isolated sections.

### Gravitational Energy

Any mass that can fall or move downhill carries potential energy:

$$E_p = m g h$$

**Example (illustrative):** A 250 kg carriage raised 1.2 m holds $E_p = 250 \times 9.81 \times 1.2 \approx 2{,}943$ J, and it can crush a limb or worker if it falls.

**Control measures**

- Lower the load to its rest position before isolation when safe to do so.
- Where lowering is not possible, support the load with mechanical blocks, pins, chains, or safety stands rated for the load.
- Do not rely on holding brakes, hydraulic holding valves, counterbalance valves, or servo drives to hold loads during service. These devices can fail, leak, or be released by the very maintenance task being performed.
- On servo and VFD vertical axes, treat the motor brake as an equipment protection device, not as a personnel safeguard, unless it is part of a validated safety function.
- Counterweights, balancers, and gas springs also store energy and need their own release or restraint steps.

### Kinetic Energy

Rotating and moving masses keep moving after power is removed. Rotational kinetic energy:

$$E_k = \tfrac{1}{2} J \omega^2$$

where $J$ is moment of inertia and $\omega$ is angular velocity.

**Example (illustrative):** A flywheel with $J = 4\ \text{kg·m}^2$ at 1500 rpm ($\omega = 1500 \times 2\pi/60 \approx 157$ rad/s) holds $E_k = 0.5 \times 4 \times 157^2 \approx 49{,}300$ J.

**Control measures**

- Allow rotation to stop fully, and confirm visually or by instrument. Do not rely on a "zero speed" display alone.
- Remember that coasting stop times can be long for high-inertia loads. A guard-locking interlock (a device that keeps a guard locked until motion stops) is the engineered solution.
- Use mechanical brakes or locking pins during maintenance where designed.
- Do not reach into a machine because it "looks stopped."
- Account for motion that can be driven by other sources, such as product flow, wind on fan blades, or gravity on inclined conveyors.

### Spring and Elastic Energy

Springs, tensioned belts, chains, clamps, and spring-applied brakes store mechanical energy:

$$E_s = \tfrac{1}{2} k x^2$$

where $k$ is the spring constant and $x$ is the compression or extension.

**Control measures**

- Release spring tension using the procedure in the manual, or restrain with rated tools or blocking.
- Be aware of spring-return actuators and spring-applied/pressure-released brakes, where removing pressure or power engages the spring and may change machine motion.
- Use spring compressors or retaining fixtures for large springs.
- Wear eye and face protection when disassembling components under spring load.

### Thermal and Chemical Energy

- **Thermal:** hot surfaces, steam lines, heated platens, ovens, extruders, and hot fluids persist after heater power is removed. Allow cool-down, apply thermal barriers, and use heat-rated PPE.
- **Chemical and process:** pipelines can contain pressurized, toxic, flammable, or corrosive material. Isolate using line valves, blinds (spades), or double block-and-bleed arrangements, and drain, vent, and purge per the process procedure.
- **Reactive or latent hazards:** residual materials, dust, or vapors may remain in equipment.

### Summary Table of Stored Energy and Release Methods

| Energy type | Example source | Release or restraint method | Verification |
| --- | --- | --- | --- |
| Electrical (capacitive) | VFD or servo DC bus | Isolate AC, wait the manufacturer's time, discharge per procedure | Voltage measurement at bus terminals |
| Electrical (battery) | UPS, battery bank | Open output and battery isolator | Terminal voltage test |
| Electrical (back-EMF) | Servo or PM motor shaft | Restrain shaft rotation | Test motor leads before touching |
| Pneumatic | Cylinders, receivers, manifolds | Close and lock supply, exhaust downstream | Gauge reads zero; cylinder moves freely if safe |
| Hydraulic | Accumulators, loaded cylinders | Lock pump, bleed accumulator, block load | Gauge reads zero; load supported |
| Gravity | Raised carriage or vertical axis | Lower or block, pin, chain | Physical confirmation of support |
| Kinetic | Flywheel, fan, coasting rotor | Wait for stop; brake or lock | Visual confirmation of stop |
| Spring | Compressed springs, tensioned belts | Controlled release or restraint | Confirm spring is unloaded or restrained |
| Thermal | Heaters, steam, hot fluid | Cool-down, insulate, drain | Surface temperature check |
| Chemical and process | Piping contents | Block-and-bleed, blind, purge | Gas test, pressure gauge zero |

### Machine Hazards

Machine hazards are classified under ISO 12100 and related standards. A hazard exists whenever a person can be exposed to energy or motion capable of causing harm.

| Hazard class | Description | Typical PLC-controlled example |
| --- | --- | --- |
| Crushing | Parts moving toward each other or a fixed surface | Press, clamp, stacker, pallet conveyor |
| Shearing | Cutting action between moving parts | Gate, cutter, shear |
| Cutting or severing | Sharp moving edges | Slitter, saw, blade |
| Entanglement | Hair, clothing, or limb wraps around rotating parts | Shaft, spindle, roller |
| Drawing-in or trapping | Body drawn into converging rotating parts | Nip point on conveyor belt or rollers |
| Impact | Moving part strikes a person | Robot arm, shuttle, AGV |
| Stabbing or puncture | Pointed moving parts | Needle, punch, fastening tool |
| Friction or abrasion | Contact with moving surfaces | Belt, wheel |
| Ejection of fluid | High-pressure fluid release | Hydraulic leak, air blast |
| Ejection of parts | Parts or tools thrown out | Broken tool, loosened workpiece |
| Electrical | Shock and arc flash | Live panel, drive terminals |
| Thermal | Burns from hot surfaces or fluids | Ovens, heaters, steam |
| Noise and vibration | Hearing loss or musculoskeletal injury | Compressors, presses |
| Radiation | Laser, UV, or ionizing sources | Laser marking, welding |
| Slips, trips, and falls | Fall from machine or on spills | Elevated platforms |

**Hazardous situations specific to automated machines**

- **Unexpected start-up**: caused by a control fault, an external signal, a stray command, restored power after an outage, or a person's inadvertent action.
- **Unexpected motion**: movement that occurs after a "stop," for example gravity drop, coasting, or a stuck valve releasing.
- **Failure to stop**: a stuck contactor, welded relay contact, or unresponsive drive.
- **Mode confusion**: operator or maintenance worker is unaware the machine is in automatic or has queued commands.
- **Interaction between subsystems**: a robot cell and conveyor, or two machines that share a work area but have separate controls.

### Risk Assessment and the Hierarchy of Controls

```mermaid
flowchart TD
    A["Determine machine limits: use, space, time"] --> B["Identify hazards and hazardous situations"]
    B --> C["Estimate risk: severity, exposure, probability of avoidance"]
    C --> D["Evaluate risk"]
    D --> E{"Risk acceptable?"}
    E -- "Yes" --> F["Document and monitor"]
    E -- "No" --> G["Apply risk reduction"]
    G --> G1["1. Inherently safe design"]
    G1 --> G2["2. Safeguarding and complementary protective measures"]
    G2 --> G3["3. Information for use: warnings, training, procedures"]
    G3 --> C
```

The three-step method of ISO 12100, in order of priority:

1. **Inherently safe design**: eliminate the hazard or reduce risk by design (lower forces and speeds, remove nip points, use lower voltage, limit stored energy, add mechanical stops).
2. **Safeguarding and complementary protective measures**: fixed guards, interlocked guards, light curtains, pressure-sensitive mats, two-hand controls, emergency stop, enabling devices.
3. **Information for use**: warning signs, labels, manuals, training, safe work procedures, and PPE.

**Risk estimation factors** commonly used in risk graphs (for example, the ISO 13849-1 method):

- **S**: severity of injury (slight or serious).
- **F**: frequency and duration of exposure (rare or frequent).
- **P**: possibility of avoiding the hazard (possible under specific conditions, or scarcely possible).

The combination of S, F, and P sets the required Performance Level, $PL_r$, from a (lowest) to e (highest) for each safety function.

### Safeguarding and Safety-Related Control Functions

**Guards**

- **Fixed guards** are the preferred measure where access is not needed during normal operation. They need tools to remove.
- **Interlocked movable guards** stop hazardous motion when opened. Where motion continues after the guard opens, use **guard locking** until the hazard has ceased.
- **Distance and opening dimensions** must follow ISO 13857 so that reaching through openings cannot contact hazards.

**Presence-sensing and other protective devices**

- **Safety light curtains and laser scanners**: detect intrusion and stop motion. Safety distance depends on stopping time, detection capability, and approach speed (see ISO 13855), and the distance formula takes the general form:

$$S = (K \times T) + C$$

where $S$ is the minimum distance from the hazard, $K$ is the approach speed constant (for example, 2000 mm/s or 1600 mm/s depending on the standard and approach direction), $T$ is the total system stopping time, and $C$ is an additional distance for intrusion tolerance. Use the exact formula and constants from the applicable edition of the standard.

- **Safety mats and bumpers**, **two-hand control devices**, **enabling switches** (three-position devices used in teach or setup modes), and **hold-to-run** controls.

**Emergency stop**

- An emergency stop is a complementary protective measure and not a substitute for guarding or isolation. It must be accessible, clearly identified, latching, and require deliberate reset.
- Stop categories (from IEC 60204-1) describe how the stop is performed:

| Stop category | Behavior |
| --- | --- |
| 0 | Immediate removal of power to actuators (uncontrolled stop) |
| 1 | Controlled stop with power available to the actuators to achieve stop, then power removed |
| 2 | Controlled stop with power remaining available to the actuators |

**Safety-rated drive functions** (IEC 61800-5-2):

- **STO (Safe Torque Off)**: removes torque-producing energy. It does not remove mains power, does not discharge the DC bus, and does not prevent motion from external forces such as gravity.
- **SS1 and SS2 (Safe Stop 1 and 2)**, **SLS (Safely Limited Speed)**, **SBC (Safe Brake Control)**, **SOS (Safe Operating Stop)**.

STO and similar functions reduce risk during operation and some service tasks but are not isolating devices. Alternative measures to full lockout require a documented risk assessment and applicable standards.

**Safety PLCs and relays**

- Safety-rated controllers and relays provide redundancy, cross-monitoring, and diagnostics to reach the required PL or SIL.
- Safety functions should be separated or clearly identified from standard control logic.
- Validate and periodically proof-test safety functions, since failures can be dangerous and undetected.

**Example: dual-channel guard interlock with feedback monitoring (conceptual)**

```iecst
(* Conceptual illustration only. Production safety logic must run on a certified safety controller or relay, *)
(* using certified function blocks, and be validated against the required Performance Level. *)
Guard_Closed := Interlock_Ch1 AND Interlock_Ch2;          (* both channels closed *)
Discrepancy  := Interlock_Ch1 XOR Interlock_Ch2;          (* channel mismatch detected *)

IF Discrepancy THEN
    Safety_Fault := TRUE;                                  (* latch fault, require reset *)
END_IF;

Run_Enable := Guard_Closed
              AND NOT Safety_Fault
              AND Contactor_Feedback_OK                    (* monitor welded contacts *)
              AND Reset_Done;
```

**Key Points**

- Standard (non-safety) PLC code and standard I/O must not be relied on to perform a safety function that requires a high PL or SIL.
- Monitoring for **discrepancy** between redundant channels and **feedback** from contactors is how dangerous failures are detected.
- Software cannot compensate for a missing mechanical guard or isolation point.

### Preventing Unexpected Start-Up and Restart

After an energy interruption, a PLC and machine must not restart in a hazardous way.

- **Require manual reset** after any safety-related stop or power restoration. Automatic restart should be avoided where it can create a hazard.
- **Power-up state:** consider how the PLC restores outputs, retentive memory, and sequence step after power loss. Behavior varies by platform, configuration, and mode switch position, so consult the manufacturer's documentation and design a deliberate, clear-area restart.
- **Mode control:** a key-operated selector for automatic, manual, and maintenance modes helps prevent unintended operation. It is a supplementary measure, not isolation.
- **Forced I/O:** forces may persist through power cycles on some platforms. Remove forces before return to service, and display forced status on the HMI.
- **Remote and networked commands:** remote starts, scheduled jobs, and vendor access paths can command motion. Disable or isolate them during servicing as an additional measure. Network isolation is not a replacement for physical energy isolation.
- **Warning of start-up:** audible and visible alarms before motion starts, plus a clear-area check, help prevent injury to anyone still in the machine.

### Safe Work Procedure for Stored Energy

```mermaid
flowchart TD
    A["Review procedure and identify all stored energy"] --> B["Stop machine using normal controls"]
    B --> C["Isolate and lock out all energy sources"]
    C --> D["Dissipate stored energy: bleed pressure, discharge capacitors"]
    D --> E["Restrain what cannot be dissipated: block, pin, chain"]
    E --> F["Verify: pressure gauges, voltage test, try-start, visual checks"]
    F --> G{"Zero energy state confirmed?"}
    G -- "No" --> C
    G -- "Yes" --> H["Perform work"]
    H --> I["Monitor for reaccumulation during long tasks"]
    I --> J["Restore: remove blocks, replace guards, clear personnel, remove locks, restart"]
```

**Procedure detail**

1. **Identify**: use drawings, labels, and the machine-specific procedure to list every energy type, magnitude, and location.
2. **Stop and isolate**: shut down normally, then operate each isolating device to the safe position and lock it.
3. **Dissipate**: bleed lines, drain accumulators, discharge capacitors using the approved method, lower raised loads, and allow motion and heat to dissipate.
4. **Restrain**: block, pin, chain, or support anything that cannot be dissipated.
5. **Verify**: read gauges, measure voltage, confirm motion has ceased, and attempt a controlled try-start from a safe position.
6. **Work**: remain alert for reaccumulation, thermal expansion, leaking valves, or other changes.
7. **Restore**: remove blocks and pins, replace guards, confirm all personnel are clear, remove locks, and restart in the specified sequence.

### Example Machine-Specific Stored Energy Inventory

**Example: palletizer cell controlled by a PLC (illustrative)**

| Energy source | Location | Type and magnitude | Release or restraint | Verification |
| --- | --- | --- | --- | --- |
| Main power | MCC bucket | 480 VAC, 3-phase | Open and lock disconnect | Voltage test phase-to-phase and to ground |
| Control power | Panel transformer | 120 VAC | Lock control breaker | Terminal block voltage test |
| Foreign voltage | Terminal strip TB5 | 230 VAC from conveyor line | Lock separate disconnect | Test each terminal |
| Servo drive DC bus | Drive cabinet | Up to about 680 VDC | Isolate AC, wait manufacturer's time | DC bus voltage measurement |
| UPS | Control cabinet | 24 VDC battery-backed | Open UPS output and battery isolator | Terminal voltage test |
| Pneumatic | Gripper and lift cylinders | 6 bar | Close and lock supply, exhaust | Gauge zero, cylinder free |
| Hydraulic | Layer-forming ram | 150 bar via accumulator | Lock pump, bleed accumulator | Gauge zero |
| Gravity | Lift carriage and gripper | 300 kg at height | Lower to stop or install support pins | Pins seated |
| Kinetic | Roller conveyor and gripper rotation | Coasting after stop | Wait for stop | Visual confirmation |
| Spring | Brake and tensioner | Spring-applied | Per manual | Confirm unloaded |

### Machine Hazard Considerations in PLC Programming and Maintenance

- **Do not use forces or overrides** to bypass interlocks or sensors on a running machine. Document and control any temporary forces.
- **Online edits and downloads** can change machine behavior without warning. Use a change-control process, and ensure the machine is in a safe state, with personnel clear, before download or mode change.
- **Teach and setup modes** need reduced speed, enabling devices, and hold-to-run controls.
- **Fault recovery** must consider hidden stored energy and incomplete cycles. A cylinder or axis left mid-stroke after a fault may move when restarted.
- **Manual jog functions** should be limited in speed and force and guarded by mode selection.
- **Simulation and dry-run testing** can reduce exposure when validating changes, as long as outputs are physically disabled or the machine is isolated.
- **Alarm and HMI design** should clearly show isolation status, energy state, and safety function status. Do not display an "isolated" state unless it is derived from a reliable feedback signal.
- **Remote access** for troubleshooting must follow a permit and approval process so that remote commands cannot cause motion while personnel are at the machine.

### Common Failure Modes

| Failure | Consequence | Prevention |
| --- | --- | --- |
| Assuming PLC output off equals no energy | Unexpected motion from stored or fault energy | Physical isolation plus dissipation and verification |
| Forgetting the DC bus | Shock or burn from drive terminals | Wait, then measure the bus |
| Not exhausting pneumatic or hydraulic circuits | Sudden actuator motion or fluid release | Lockable dump valves; gauge verification |
| Relying on a holding brake or valve | Dropped load | Mechanical blocking |
| Reaccumulation after isolation | Pressure or heat returns during work | Re-check; use positive isolation like blinds |
| Skipping the try-start | Missed isolation error | Include functional verification |
| Defeating interlocks | Direct exposure to hazards | Tamper-resistant interlocks; supervised bypass procedure |
| Using standard logic for a safety function | Dangerous failure undetected | Certified safety components and validated design |
| Unexpected restart after power restoration | Injury to workers inside machine | Manual reset; deliberate restart logic |
| Missing or outdated energy inventory | Unidentified energy source | Update after every modification |
| Working alone on stored energy tasks | No rescue or second check | Buddy system for high-risk tasks |
| Opening fittings under pressure | Whip, spray, or injection injury | Verify zero pressure first |

### Training, Documentation, and Program Management

- **Training**: personnel should be able to recognize all forms of stored energy, understand why control-system state is not isolation, and apply the machine-specific procedure.
- **Machine-specific energy inventories** and procedures should be maintained for each machine, with schematics, tags, and labels that match.
- **Labeling**: mark capacitor discharge times, accumulator locations, foreign voltage, and pressure test points.
- **Management of change**: modifications (new drives, added cylinders, new accumulators, controller changes) can add stored energy or hazards. Update inventories, risk assessments, and training before release.
- **Validation and verification**: confirm safety functions meet the required PL or SIL after installation and after changes, and keep records.
- **Periodic review**: audit practices, test safety functions at defined intervals, and investigate near-misses.
- **Contractors and vendors**: share energy inventories and ensure their procedures are compatible with site rules.

**Conclusion**

Stored energy and machine hazards require a layered approach: recognize every form of energy that can remain in or be introduced to a machine, isolate and dissipate or restrain it, and verify the zero-energy state before work begins. In PLC-controlled equipment, the control system is a source of commands and a provider of safety functions when properly designed, but it is not a substitute for physical isolation, mechanical restraint, or guarding. Combining risk assessment, inherently safe design, safeguarding, safety-rated controls, disciplined procedures, and training reduces the likelihood and severity of injury. Numerical limits, wait times, stop-time constants, and clause requirements vary by equipment, edition, and jurisdiction, so the manufacturer's documentation and the governing standards are the final authority.

**Related Topics**

- Lockout and Tagout Procedures
- Establishing an Electrically Safe Work Condition
- VFD and Servo Drive DC Bus Discharge Procedures
- Safe Torque Off and Safety-Rated Drive Functions
- Risk Assessment for Machinery (ISO 12100)
- Performance Level and SIL Determination (ISO 13849-1, IEC 62061)
- Safeguarding: Fixed Guards, Interlocks, and Guard Locking
- Light Curtains, Laser Scanners, and Safety Distance Calculations (ISO 13855)
- Emergency Stop Design and Stop Categories
- Pneumatic and Hydraulic Safety, Accumulator Handling
- Safe Handling of Vertical Axes and Gravity Loads
- Preventing Unexpected Start-Up and Safe Restart Design
- Safety PLCs and Safety Relays
- Machine Safety Validation and Periodic Testing
- Management of Change for Control Systems