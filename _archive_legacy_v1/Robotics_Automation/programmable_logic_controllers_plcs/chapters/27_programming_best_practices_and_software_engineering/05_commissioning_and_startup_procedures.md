## Commissioning and Startup Procedures


### Overview

**Commissioning** is the structured process of verifying that a PLC-controlled system has been installed correctly, performs as specified, and is safe to hand over for operation. **Startup** is the controlled transition from verified-but-idle equipment to running with real process material, loads, or product. The two overlap heavily in practice, but they answer different questions:

| Question | Phase | Typical evidence |
| --- | --- | --- |
| Was it built and wired as designed? | Pre-commissioning (static checks) | Inspection records, insulation and continuity results |
| Does the control logic do what the specification says? | Functional commissioning | Signed test protocols, I/O and loop check sheets |
| Can it run the real process safely and stably? | Startup and tuning | Trend records, tuning sheets, performance run |
| Has the customer accepted it? | Site Acceptance Test (SAT) | Signed SAT certificate, punch list closure |

**Key Points**

- Commissioning proceeds from the least hazardous checks (de-energized, no motion) toward the most hazardous (energized, moving, live process). Never skip ahead.
- Every step needs an objective, written expected result and a recorded actual result.
- Every temporary change (forces, bypasses, simulation, modified setpoints) must be tracked and removed or formally accepted before handover.
- Take a program backup at each milestone so any regression can be traced and reverted.
- Vendor hardware and software behave differently in details such as force handling, analog ranges, and fault reactions. Confirm against the manufacturer's documentation for the specific platform and firmware version.

### Terminology and Test Stages

- **Factory Acceptance Test (FAT):** Testing at the supplier's facility, before shipment, against the functional specification. Often uses simulated field signals.
- **Site Acceptance Test (SAT):** Testing at the installation site with real field devices and, ideally, the real process.
- **Cold commissioning (dry run):** Testing with power available but no process material or hazardous energy. Examples are running pumps on water or running conveyors empty.
- **Hot (wet) commissioning:** Testing with real process material, product, or full-load conditions.
- **Loop check:** End-to-end verification of one signal path, from field device through wiring and I/O module to the PLC tag and on to the HMI/SCADA, or in the reverse direction for outputs.
- **Punch list:** The tracked list of open defects, incomplete work, and deviations, each with an owner and closure status.
- **IQ/OQ/PQ:** In regulated industries (pharmaceutical, food, medical), commissioning aligns to Installation Qualification, Operational Qualification, and Performance Qualification, typically following GAMP-style validation practice. Requirements vary by regulator and company procedure.

### Commissioning Lifecycle

```mermaid
flowchart TD
    A["Planning and documentation review"] --> B["Factory Acceptance Test (FAT)"]
    B --> C["Delivery and installation check"]
    C --> D["Static checks (de-energized)"]
    D --> E["Controlled power-up"]
    E --> F["Software load and configuration compare"]
    F --> G["I/O and loop checks"]
    G --> H["Communications verification"]
    H --> I["Functional tests (interlocks, sequences, safety)"]
    I --> J{"Punch list clear?"}
    J -- "No" --> K["Correct, retest, log deviation"]
    K --> I
    J -- "Yes" --> L["Process startup and tuning"]
    L --> M["Site Acceptance Test (SAT)"]
    M --> N["Handover, backups, training"]
```

### Phase 1: Planning and Documentation Review

Before touching the equipment, assemble and verify the controlled document set.

- **Functional Design Specification (FDS):** Defines required behavior, modes, sequences, and alarms. It is the source of every expected result.
- **P&IDs, electrical schematics, panel layouts, and I/O lists:** Confirm the revision matches the installed plant. Mark discrepancies for red-lining.
- **Cause-and-effect matrices and interlock lists:** These become the interlock test cases.
- **Network architecture and IP/address plan:** Includes device names, subnets, VLANs, and fieldbus node addresses.
- **Test protocols and check sheets:** Prepared in advance, with pass/fail criteria, tester and witness signature fields, and date fields.
- **Software baseline:** Version-controlled project, with identifiers such as file hash, project version, and library versions recorded.
- **Resources and access:** Approved personnel, permits to work, calibrated instruments (with valid calibration certificates), licenses, passwords, and spare parts.

**Key Points**

- A test with no written expected result cannot fail, so it proves nothing.
- Establish a **change control** route before starting. Field modifications during commissioning are inevitable and must be recorded.

### Phase 2: Factory Acceptance Test

FAT catches defects while they are cheap to fix.

- Verify hardware against the bill of materials (part numbers, firmware versions, rack layout).
- Load and run the final program, and exercise logic with I/O simulators, test switches, or a simulated process model.
- Test every mode, sequence step, interlock, and alarm at least once against the FDS.
- Verify HMI/SCADA screens, tag links, alarm text, and navigation.
- Test failure behavior, including power cycling, communication loss, and sensor failure.
- Record and close (or formally carry over) all deviations before shipment.

FAT does not replace SAT, since it cannot verify field wiring, real instruments, or process dynamics.

### Phase 3: Pre-Power Static Checks

Static checks are performed with all power isolated and locked out.

| Check | Purpose | Notes |
| --- | --- | --- |
| Visual inspection | Damage, contamination, loose parts, correct components | Compare to the layout drawing |
| Terminal torque and ferrules | Prevent loose or fatigued connections | Use calibrated torque tools per manufacturer values |
| Wire and device labeling | Traceability | Match schematic tags |
| Point-to-point continuity | Wiring matches drawings | "Ringing out" cables |
| Protective bonding (earthing) continuity | Fault-current path integrity | Measure per applicable standard |
| Insulation resistance | Insulation integrity | Commonly 500 VDC test, with a minimum of about 1 MΩ per circuit under IEC 60204-1 practice; **disconnect or isolate electronics, I/O modules, drives, and surge protectors first** |
| Shield termination | Noise immunity | Commonly grounded at one end for analog signals; follow the project's grounding scheme |
| Fuse, breaker, and overload ratings | Protection | Verify against the schematic and motor nameplates |
| Supply voltage measurement | Correct source and phasing | Check phase rotation for three-phase supplies |
| Enclosure conditions | Cooling, filters, sealing | Fans and heaters correctly wired |

**Warning:** Applying insulation-test voltage to connected electronics can destroy them. Consult the manufacturer's guidance and lift or isolate sensitive circuits.

Applicable standards include IEC 60204-1 (Clause 18, Verification), NFPA 79, and NFPA 70E for electrical safety in the workplace. Editions and legal requirements differ by region and jurisdiction.

### Phase 4: Controlled Power-Up

The objective of power-up is to bring the system alive in small, observable steps.

1. **Isolate outputs and loads.** Remove output power fuses, open output field-power isolators, or disconnect motor power so that an unexpected logic state cannot move equipment.
2. **Verify the control power supply.** For a 24 VDC supply, confirm polarity, nominal voltage, and acceptable ripple. Verify the supply's rating against total load.
3. **Power the PLC alone.** Watch the diagnostic LEDs and confirm no hardware fault.
4. **Verify the hardware inventory.** Compare installed modules to the configured hardware, including catalog numbers, firmware, and slot positions.
5. **Set the clock.** Configure time zone and time synchronization, since timestamps underpin alarm and event logs.
6. **Check memory state.** Clear stale retained data on first start. Confirm no forces are active.
7. **Load the baseline program and configuration.** Perform an online-to-offline compare to confirm the controller contains what the version-controlled project contains.
8. **Take the first backup.** Record the file name, hash, and time.
9. **Progressively enable field power.** Enable input power first and verify input states. Enable output power only after the output logic is proven safe.

**Key Points**

- Unexpected startup behavior often comes from retained memory, uninitialized data, or default hardware configurations left over from earlier testing.
- Perform the first RUN transition with outputs disabled whenever possible.

### Phase 5: I/O Checkout and Loop Checks

#### Discrete Inputs

A discrete (digital) input reports an on/off state from a field device.

- Actuate each device physically (press the button, lift the float, cover the sensor) and confirm the correct PLC bit changes, the correct HMI indicator changes, and the state matches the expected normally-open or normally-closed logic sense.
- For **sinking versus sourcing** compatibility: a sourcing (PNP) sensor supplies positive voltage to the input, and a sinking (NPN) sensor connects the input to common. Verify that sensor type matches the input module type.
- Two-wire proximity sensors have leakage current, which can hold a high-impedance input on. Verify with a bleeder resistor if inputs appear "stuck."

#### Discrete Outputs

- Test outputs with permission from the operations team and with safe surroundings confirmed.
- Use a forcing function or a dedicated commissioning test routine to energize each output. Confirm the correct field device responds. Where possible, confirm output-side feedback (auxiliary contact, limit switch).
- Forced values are a temporary override of normal program logic. Forcing behavior varies by vendor, so consult platform documentation.

#### Analog Inputs

A 4–20 mA signal represents a process variable, with 4 mA at the bottom of the measurement range and 20 mA at the top. The non-zero bottom ("live zero") lets the system distinguish a true zero reading from a broken wire.

$$I_{mA} = 4 + 16 \cdot \frac{PV - PV_{min}}{PV_{max} - PV_{min}}$$

Many platforms map 4–20 mA into raw counts. As an illustration, Siemens S7-series analog inputs commonly use a nominal 0 to 27648 count range for 4 to 20 mA:

$$N = \frac{I_{mA} - 4}{16} \times 27648$$

The percent-of-span error is:

$$e_{\%} = \frac{PV_{indicated} - PV_{expected}}{PV_{max} - PV_{min}} \times 100$$

**Example**

A pressure transmitter is ranged 0 to 10 bar. A calibrator injects a signal simulating 6 bar.

- Expected current: $I = 4 + 16 \times 0.6 = 13.6$ mA
- Expected raw counts (0–27648 mapping): $N = 0.6 \times 27648 \approx 16589$
- Indicated value on the HMI: 6.02 bar
- Error: $e = \frac{6.02 - 6.00}{10} \times 100 = 0.2\%$ of span

If the project tolerance is ±0.5% of span, the point passes.

Typical loop-check points are 0%, 25%, 50%, 75%, and 100% of span, tested upscale and downscale where hysteresis matters. Acceptance tolerance is project- and instrument-specific.

**Signal chain for one analog input loop:**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 230" width="100%" role="img" aria-label="Analog input signal chain">
<text x="450" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#333333">Analog Input Signal Chain (svg_diagram)</text>
<rect x="10" y="50" width="150" height="60" rx="6" fill="#eef4ff" stroke="#333333" />
<text x="85" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Field</text>
<text x="85" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Transmitter</text>
<rect x="190" y="50" width="150" height="60" rx="6" fill="#eef4ff" stroke="#333333" />
<text x="265" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Junction Box /</text>
<text x="265" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Marshalling</text>
<rect x="370" y="50" width="150" height="60" rx="6" fill="#eef4ff" stroke="#333333" />
<text x="445" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">AI Module</text>
<text x="445" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">(ADC)</text>
<rect x="550" y="50" width="150" height="60" rx="6" fill="#eef4ff" stroke="#333333" />
<text x="625" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">PLC Program</text>
<text x="625" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Scaling</text>
<rect x="730" y="50" width="150" height="60" rx="6" fill="#eef4ff" stroke="#333333" />
<text x="805" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">HMI / SCADA</text>
<text x="805" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Display, Alarm</text>
<line x1="160" y1="80" x2="188" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="340" y1="80" x2="368" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="520" y1="80" x2="548" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="700" y1="80" x2="728" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="85" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Inject or</text>
<text x="85" y="156" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">simulate mA</text>
<text x="265" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Terminal ID,</text>
<text x="265" y="156" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">continuity, polarity</text>
<text x="445" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Raw counts</text>
<text x="445" y="156" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">and channel status</text>
<text x="625" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Engineering units,</text>
<text x="625" y="156" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">quality flag</text>
<text x="805" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Correct tag, units,</text>
<text x="805" y="156" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">alarm limits</text>
</svg>

#### Wire-Break and Out-of-Range Detection

Under the NAMUR NE43 convention, a valid measurement lies roughly between 3.8 and 20.5 mA. Signals below about 3.6 mA or above about 21 mA indicate a failure such as a broken wire, short, or transmitter fault. Using the 0–27648 mapping, those thresholds correspond to approximately −691 counts (3.6 mA) and 29376 counts (21 mA). Verify that each analog input flags a fault at these conditions. Actual module behavior and diagnostic thresholds vary by manufacturer and module configuration.

**Example**

A scaling function block with simulation capability and failure detection, written in IEC 61131-3 Structured Text:

```st
FUNCTION_BLOCK FB_AI_Scale
VAR_INPUT
    RawIn       : INT;            // Raw counts from analog input module
    RawLo       : INT := 0;       // Counts at 4 mA
    RawHi       : INT := 27648;   // Counts at 20 mA
    EuLo        : REAL := 0.0;    // Engineering value at 4 mA
    EuHi        : REAL := 100.0;  // Engineering value at 20 mA
    FaultLoRaw  : INT := -691;    // Approx. 3.6 mA
    FaultHiRaw  : INT := 29376;   // Approx. 21 mA
    SimEnable   : BOOL;           // Commissioning simulation switch
    SimValue    : REAL;           // Simulated engineering value
END_VAR
VAR_OUTPUT
    EuOut       : REAL;           // Scaled value
    BadQuality  : BOOL;           // Signal failure or configuration error
    SimActive   : BOOL;           // Must raise a persistent alarm
END_VAR
VAR
    LastGood    : REAL;
    Span        : REAL;
END_VAR

Span := INT_TO_REAL(RawHi) - INT_TO_REAL(RawLo);
SimActive := SimEnable;

IF SimEnable THEN
    EuOut := SimValue;
    BadQuality := FALSE;
ELSIF (Span = 0.0) OR (RawIn < FaultLoRaw) OR (RawIn > FaultHiRaw) THEN
    BadQuality := TRUE;
    EuOut := LastGood;            // Hold last good value
ELSE
    BadQuality := FALSE;
    EuOut := EuLo + (EuHi - EuLo) *
             ((INT_TO_REAL(RawIn) - INT_TO_REAL(RawLo)) / Span);
    LastGood := EuOut;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Injected mA | Raw counts | EuOut (0–100) | BadQuality |
| --- | --- | --- | --- |
| 4.0 | 0 | 0.0 | FALSE |
| 12.0 | 13824 | 50.0 | FALSE |
| 20.0 | 27648 | 100.0 | FALSE |
| 2.0 (wire break) | about −3456 | last good value | TRUE |

The listed counts assume the nominal 0–27648 mapping. Some modules clamp or report a fixed underflow or overflow value instead of a proportional count, so the last row may differ on real hardware.

#### Analog Outputs

- Command values of 0%, 25%, 50%, 75%, and 100% through a controlled manual test.
- Measure the loop current at the terminals with a calibrated meter and compare to the expected value from the current formula.
- Verify the final element (valve, drive) response: direction, stroke range, and travel time.
- Check **fail-safe position** (fail open, fail closed, or hold last) by removing signal or air supply as the procedure allows.

#### Temperature, Counter, and Special Inputs

- **Thermocouples and RTDs:** Verify sensor type and wire configuration (2-, 3-, or 4-wire) in the module setup. Check a known reference temperature (ice bath or dry-block calibrator) where feasible, and confirm cold-junction compensation.
- **Encoders and high-speed counters:** Rotate the shaft manually, verify count direction, counts per revolution, and reset behavior.
- **Weigh cells and other special modules:** Follow the module's calibration procedure and record calibration data.

#### Motors and Drives

- **Bump test:** Momentarily start the motor uncoupled from the load to verify direction of rotation. Correct direction by swapping two phases or by drive parameter, depending on the design.
- Verify motor nameplate data is entered correctly in the drive (rated current, voltage, frequency, speed).
- Verify acceleration and deceleration ramps, minimum and maximum speed, and drive fault reporting to the PLC.
- Test overload and thermal protection reporting.

### Phase 6: Communications Verification

- **Addressing:** Confirm no duplicate IP addresses, correct subnet masks and gateways, and unique device names or node addresses on the network.
- **Physical layer:** Test copper and fiber cables (certification or link tests), verify RS-485 termination and polarity, and check connector integrity.
- **Network configuration:** Verify switch settings, VLANs, port speeds and duplex, and multicast handling where the protocol depends on it (for example, EtherNet/IP implicit messaging).
- **Cyclic I/O exchange:** Verify update rates (for example, Requested Packet Interval or PROFINET update time), and confirm I/O data mapping in both directions.
- **Loss-of-communication tests:** Disconnect a cable or power off a device, then verify the PLC raises a diagnostic, the affected outputs adopt their programmed fail-safe state, and recovery is clean when the link is restored.
- **Higher-level links:** Verify OPC, MQTT, or other gateway tag mapping, historian recording, alarm and event forwarding, and time synchronization (NTP or PTP).
- **Cybersecurity basics:** Change default passwords, disable unused services and ports, apply the network segmentation design, and record the approved configuration. Security requirements are project-specific and often follow IEC 62443 practice.

### Phase 7: Functional Testing

#### Device-Level Tests

Confirm each motor, valve, and instrument operates in Manual mode, from both local and remote control points as specified.

#### Interlocks and Permissives

An **interlock** prevents or stops an action when a condition is unsafe or improper, and a **permissive** is a condition that must be true before an action is allowed. Test each item from the cause-and-effect matrix in both directions:

- Condition false: action must be blocked or must trip.
- Condition true: action must be allowed.
- Verify the associated alarm text, priority, and reset behavior.

#### Sequences and Modes

- Run each sequence step by step on the first attempt, using step-through or hold functions where available.
- Test every mode transition (Manual, Auto, Maintenance) and confirm **bumpless transfer** (no output jump) where specified.
- Test abnormal paths, including abort, hold, timeout, and restart.

#### Alarms

- Verify each setpoint, deadband, delay, priority, and message text.
- Test acknowledge, silence, and shelving behavior as designed.
- Verify the alarm reaches the HMI, historian, and any notification system.

#### Power and Restart Behavior

- Perform a controlled power cycle and verify the system restarts to a defined safe state.
- Verify which data is retentive and which resets.
- Confirm behavior after controller STOP-to-RUN transitions, warm restarts, and cold restarts, since these differ by platform.

#### Safety Functions

- Emergency stops, safety gates, light curtains, and safety-rated logic require validation by qualified personnel against the risk assessment and applicable machine-safety standards (for example ISO 13849-1, IEC 62061, or IEC 61511 for process safety).
- Record the safety program signature or checksum, verify configuration is locked, and measure safety response times where required.
- Do not use temporary bypasses on safety functions in standard commissioning logic. Any necessary override follows a formal, authorized safety procedure.

#### Temporary Bypass Management

Process interlock bypasses sometimes are needed for testing. Make them authorized, visible, logged, and time-limited:

```st
FUNCTION_BLOCK FB_TimedBypass
VAR_INPUT
    Request : BOOL;            // Authorized request, e.g., keyswitch AND engineer login
    MaxTime : TIME := T#30M;   // Maximum permitted bypass duration
END_VAR
VAR_OUTPUT
    Active  : BOOL;            // Bypass currently effective
    Expired : BOOL;            // Time limit reached
END_VAR
VAR
    Tmr : TON;
END_VAR

Tmr(IN := Request, PT := MaxTime);
Expired := Tmr.Q;
Active  := Request AND NOT Tmr.Q;
END_FUNCTION_BLOCK
```

**Key Points**

- Each active bypass should raise a persistent alarm and be recorded in an event log.
- Before handover, search the project for all bypass, force, and simulation references and confirm none remain active.

### Phase 8: Process Startup

Startup uses a defined sequence with pre-start checks, permissives, and confirmation of feedback.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> PreStartChecks: Start command
    PreStartChecks --> Starting: All permissives true
    PreStartChecks --> Held: Permissive missing
    Held --> PreStartChecks: Condition restored
    Starting --> Running: Feedback confirmed within timeout
    Starting --> Faulted: Feedback timeout
    Running --> Stopping: Stop command
    Running --> Faulted: Trip
    Stopping --> Stopped: Stop confirmed
    Faulted --> Stopped: Reset after cause cleared
```

#### Startup Checklist

1. Confirm all cold-commissioning tests are signed off and the punch list contains no safety-critical or blocking items.
2. Confirm required personnel, operating procedures, and emergency response are in place.
3. Verify manual valves, isolation points, utilities (power, air, water, steam), and lubrication are in the correct condition.
4. Start with a **benign medium** where the design allows (for example water instead of product) to prove hydraulics, flow, and leak tightness.
5. Introduce load or product gradually. Increase throughput in steps rather than jumping to full rate.
6. Watch trends, motor currents, temperatures, and pressures during each step.
7. Hold at each stage until readings are stable and match expectations.
8. Only then run in Auto with the full sequence and alarms live.

**Key Points**

- Assign a single startup coordinator with authority to stop the activity.
- Keep a shift-based commissioning log of events, changes, and observations.
- Have an agreed stop criterion (a trip limit, temperature, or vibration threshold) before starting.

### Phase 9: Loop Tuning

A **PID controller** computes an output from the proportional, integral, and derivative action on the error between setpoint and process variable. Tuning selects parameters so the loop responds quickly without excessive overshoot or oscillation.

**Open-loop step test (bump test).** With the controller in Manual, make a small step in output and record the process response. Fit a first-order-plus-dead-time (FOPDT) model:

$$G(s) = \frac{K e^{-\theta s}}{\tau s + 1}$$

where $K$ is process gain, $\tau$ is the time constant, and $\theta$ is dead time.

**Lambda (IMC-style) PI tuning** uses a chosen closed-loop time constant $\lambda$:

$$K_c = \frac{\tau}{K(\lambda + \theta)}, \quad T_i = \tau$$

A larger $\lambda$ gives a slower, more robust response.

**Ziegler-Nichols closed-loop method** uses the ultimate gain $K_u$ (the proportional gain at sustained oscillation) and ultimate period $P_u$. Classic PID settings are:

$$K_c = 0.6K_u, \quad T_i = \frac{P_u}{2}, \quad T_d = \frac{P_u}{8}$$

This method deliberately drives the loop to the edge of instability. It is usually inappropriate on hazardous, slow, or expensive processes, and the resulting tuning is often too aggressive. [Inference] Most commissioning engineers therefore prefer open-loop step-test methods on live plants, though practice varies by industry.

**Practical tuning notes**

- Confirm the sensor, control valve, and scaling work correctly first. Poor tuning is often a symptom of a sticking valve, noisy signal, or wrong scaling.
- Set the control loop execution time (sample time) appropriately for the process time constant, and keep it constant.
- Verify output limits, anti-windup, and setpoint ramping.
- Test setpoint changes and disturbance rejection, and record before-and-after trends.

### Phase 10: Performance Verification and SAT

- Run the plant or machine at agreed rates for a defined period (reliability or performance run) and log availability, throughput, rejects, and alarms.
- Execute the SAT protocol, which repeats a defined subset of FAT tests on the installed system plus process-level acceptance criteria.
- Record deviations, and classify each as blocking, to be fixed before acceptance, or non-blocking, accepted with an owner and due date.
- Check controller resource margins: scan time, memory usage, and communication load. The scan-time watchdog must exceed the worst-case scan time with a margin:

$$T_{WD} \geq n \cdot T_{scan,max}$$

[Inference] Values of $n$ between about 2 and 3 are a common rule of thumb. The right margin depends on the platform, the task structure, and the process safety requirements.

### Phase 11: Handover and Documentation

The commissioning record set generally includes:

- Signed FAT and SAT protocols, loop check sheets, interlock test sheets, and safety validation records
- Final punch list with closure evidence
- As-built electrical drawings, P&IDs, network diagrams, and I/O lists
- Final program backup with hash and version, plus configuration exports (HMI, drives, network devices, safety)
- Tuning records and final parameter sets
- Password, license, and access-control records handled per the client's security procedure
- Spare parts list, operation and maintenance manuals, and training records
- Change log and lessons learned
- Formal handover certificate marking the beginning of warranty, where applicable

Store at least two copies of the final backup in separate locations, and confirm the archive can be restored by testing it on an offline controller or simulator.

### Common Problems and Troubleshooting

| Symptom | Probable cause | First checks |
| --- | --- | --- |
| Controller faults on first RUN | Hardware configuration mismatch, missing module, or program error | Diagnostic buffer, module inventory, fault log |
| Input stuck on | Leakage current, wrong sink/source type, shorted wire | Measure voltage at the terminal, disconnect field wire |
| Input never turns on | Open circuit, missing supply, wrong polarity | Check field power and terminal continuity |
| Output not energizing | Blown output fuse, no field power, wrong common | Measure at the terminal, then check the load |
| Noisy analog reading | Poor shield grounding, ground loop, nearby VFD cables | Inspect shield termination and cable routing |
| Analog reads fault at low end | Wire break, wrong input range configuration, loop not powered | Measure loop current and check module range setting |
| Intermittent communication | Duplicate IP, bad cable, missing termination, switch misconfiguration | Link LEDs, network diagnostics, cable test |
| Motor runs backward | Phase order or drive direction parameter | Bump test, swap phases or change parameter |
| Sequence hangs in a step | Missing feedback, timeout too short, interlock false | Trace the transition condition in online view |
| Values reset after power cycle | Data not retentive, battery or memory issue | Check retention configuration and battery or storage state |

Troubleshooting behavior and diagnostic tools vary by vendor. Refer to the manufacturer's diagnostic documentation for the specific controller family.

### Safety During Commissioning

- **Lockout/tagout (LOTO):** Isolate and verify zero energy before wiring changes and static checks.
- **Permit to work:** Use formal permits for energized work, confined spaces, work at height, and hot work.
- **Arc-flash and shock risk:** Follow the site's electrical safety program (for example NFPA 70E) and use appropriate PPE and rated test instruments.
- **Forcing and bypass risk:** Forced I/O can hold outputs on while the program shows otherwise. Announce forces, tag them visibly, and log them.
- **Clear communication:** Radio or verbal confirmation before starting any equipment, with the area confirmed clear.
- **Emergency stops first:** Verify emergency stops and safety circuits before any motion testing.
- **Stored energy:** Address pneumatic, hydraulic, spring, gravity, and capacitor energy in the risk assessment.
- **Authorization:** Only trained and authorized personnel operate equipment and change programs.

Requirements differ by jurisdiction, employer, and site rules.

### Example: Loop Check Record

**Example**

| Field | Value |
| --- | --- |
| Tag | PT-101 |
| Description | Feed line pressure |
| I/O address | AI module slot 3, channel 2 |
| Range | 0 to 10 bar |
| Tolerance | ±0.5% of span |
| Tester / Witness | (name) / (name) |
| Date | (date) |

| Test point | Injected mA | Expected (bar) | Indicated (bar) | Error (% span) | Pass/Fail |
| --- | --- | --- | --- | --- | --- |
| 0% | 4.0 | 0.00 | 0.01 | 0.1 | Pass |
| 25% | 8.0 | 2.50 | 2.51 | 0.1 | Pass |
| 50% | 12.0 | 5.00 | 5.01 | 0.1 | Pass |
| 75% | 16.0 | 7.50 | 7.52 | 0.2 | Pass |
| 100% | 20.0 | 10.00 | 10.02 | 0.2 | Pass |

Additional checks for this tag: HMI tag and units correct (Pass), High alarm at 8.5 bar (Pass), High-High trip at 9.0 bar (Pass), wire-break detection at less than 3.6 mA (Pass).

### Conclusion

Effective commissioning is a disciplined, staged verification: prove the installation before energizing, prove the electronics before connecting loads, prove each signal before running sequences, and prove the sequences before introducing the process. Written protocols with objective expected results, controlled temporary changes, regular backups, and complete handover records turn commissioning from an improvised troubleshooting exercise into a repeatable engineering process, with accepted risk and a documented baseline for future maintenance and modification.

**Next Steps**

- Build reusable check-sheet templates for loop checks, interlocks, and sequences
- Practice commissioning workflows on a PLC simulator or a small training rig
- Study the validation and safety standards relevant to the target industry

**Related Topics**

- Factory and Site Acceptance Test protocol design
- Loop checking and instrument calibration
- PID tuning methods and diagnostics
- Interlock and cause-and-effect matrix design
- Functional safety validation (ISO 13849-1, IEC 62061, IEC 61511)
- PLC program version control and backup strategies
- Management of change and configuration management
- Industrial network commissioning (PROFINET, EtherNet/IP, Modbus)
- Drive commissioning and motor control
- Simulation and digital-twin-based virtual commissioning
- GAMP validation, IQ/OQ/PQ documentation
- Industrial cybersecurity hardening (IEC 62443)