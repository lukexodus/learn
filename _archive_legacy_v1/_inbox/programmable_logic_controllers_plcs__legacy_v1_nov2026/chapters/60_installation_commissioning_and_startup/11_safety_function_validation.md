## Safety Function Validation


### Overview and Purpose

**Safety function validation** is the documented process of demonstrating, with objective evidence from analysis and testing, that every safety function of a machine or process, as installed and configured, meets its **Safety Requirements Specification (SRS)**. It is the last major gate before a PLC-controlled machine is released for production.

A **safety function** is a function whose failure can immediately increase risk. Examples are an emergency stop, a guard-door interlock, a light-curtain stop, a safely limited speed, and a Safe Torque Off (STO) command to a drive. Each one is a chain of sensing, logic, and actuation (an input device, a safety controller or relay, an output device such as a drive or contactor), together with the communication between them.

Validation answers three questions:

1. Does each safety function **do what the SRS says** (trigger, reaction, safe state, response time, reset behavior)?
2. Does it **fail safely** when a component, wire, supply, or network connection fails?
3. Is the **as-built system identical** to what was designed and calculated (hardware, safety program, parameters, versions)?

**Key Points**

- Validation covers the installed system. Calculations, simulation, and vendor certificates support validation but do not replace on-machine testing.
- Validation combines **analysis** (documents, circuits, fault lists, calculations) with **testing** (functional tests and fault injection).
- Validation must be repeatable and traceable. Every safety function maps to test cases, results, a tester, a date, and a software and parameter version.
- Any change that affects a safety function triggers re-validation of the affected functions.
- Requirements and clause numbers differ by standard edition, jurisdiction, and application sector. Confirm them against the standards and regulations applicable to the project.

### Verification vs Validation

| Aspect | Verification | Validation |
| --- | --- | --- |
| Question | "Was the design built correctly against its design inputs?" | "Does the installed system fulfil the specified safety requirements?" |
| Typical timing | During and after design, before and during integration | After installation and commissioning, on the actual machine |
| Typical activities | PL or SIL calculation, code review, unit tests, FAT | End-to-end functional tests, fault injection, response and stopping time measurement, sign-off |
| Typical evidence | Calculation reports, review minutes, FAT records | Validation report, test records, measurement traces, signed acceptance |

### Standards and Regulatory Context

| Standard or regulation | Scope relevant to validation |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction, the source of the required safety functions |
| ISO 13849-1 and ISO 13849-2 | Performance Level (PL) design and the validation process (analysis, fault lists, testing) for safety-related parts of control systems |
| IEC 62061 | Machinery functional safety using Safety Integrity Level (SIL), including validation of the safety-related control system |
| IEC 61508 (Parts 1 to 7) | Generic functional safety lifecycle, including overall safety validation and software safety validation |
| IEC 61511 / ISA-84 | Process industry safety instrumented systems (SIS), including commissioning and validation of safety instrumented functions |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines, including stop categories and verification of electrical safety |
| IEC 61800-5-2 | Safety functions of adjustable speed drives (STO, SS1, SS2, SOS, SLS, SDI, SBC, and others) |
| ISO 13850 | Emergency stop function |
| ISO 14119 / ISO 14118 | Interlocking devices associated with guards, and prevention of unexpected start-up |
| ISO 13855 | Positioning of safeguards with respect to approach speeds, used for safety distance |
| IEC 61496 | Electro-sensitive protective equipment (light curtains, laser scanners) |
| ISO 13851 | Two-hand control devices |
| ISO 10218-1/-2, ISO/TS 15066 | Industrial robot safety and collaborative operation [version-dependent: confirm the current edition and whether collaborative requirements have been merged into ISO 10218] |
| EU Machinery Directive 2006/42/EC and Regulation (EU) 2023/1230 | Legal framework in the EU. The Regulation applies from 20 January 2027 [confirm the current transition status] |
| ANSI/RIA R15.06, ANSI B11 series | North American equivalents for robots and machine tools |

### Core Concepts Refresher

**Performance Level (PL)** is the ISO 13849-1 discrete level (a to e) of a safety function's ability to perform under foreseeable conditions. It is derived from the control architecture **category**, the mean time to dangerous failure (**MTTFd**), the diagnostic coverage (**DC**), and the resistance to common cause failure (**CCF**).

**Safety Integrity Level (SIL)** is the IEC 61508 / IEC 62061 / IEC 61511 discrete level (1 to 4; machinery typically uses 1 to 3) of the risk reduction a safety function provides. It is derived from failure probability, hardware fault tolerance, and systematic capability.

| PL | Average probability of dangerous failure per hour, $PFH_D$ (1/h) | Indicative SIL band (PFH only) |
| --- | --- | --- |
| a | $\geq 10^{-5}$ to $< 10^{-4}$ | none |
| b | $\geq 3 \times 10^{-6}$ to $< 10^{-5}$ | SIL 1 |
| c | $\geq 10^{-6}$ to $< 3 \times 10^{-6}$ | SIL 1 |
| d | $\geq 10^{-7}$ to $< 10^{-6}$ | SIL 2 |
| e | $\geq 10^{-8}$ to $< 10^{-7}$ | SIL 3 |

A $PFH_D$ in the right band is necessary but not sufficient. The category, DC, CCF, software, and systematic requirements must also be met.

| Category | Essence |
| --- | --- |
| B | Basic safety principles, no fault tolerance |
| 1 | Well-tried components and principles |
| 2 | Periodic testing by the control system, with a test rate at least 100 times the demand rate |
| 3 | Single-fault tolerance, single faults detected where reasonably practicable |
| 4 | Single-fault tolerance, single faults detected at or before the next demand, accumulation of faults tolerated |

| Diagnostic coverage (DC) | Range |
| --- | --- |
| None | less than 60 % |
| Low | 60 % to less than 90 % |
| Medium | 90 % to less than 99 % |
| High | 99 % or more |

**Safe state** is the condition in which the hazard is not present. For most electrical drives this means torque removed (and the brake applied where needed). Whether torque removal alone is safe depends on the load. Vertical axes, rotating masses, and external forces need a brake or other mechanical measure.

**Stop categories (IEC 60204-1)**

| Category | Behavior |
| --- | --- |
| 0 | Uncontrolled stop by immediate removal of power to the actuators |
| 1 | Controlled stop with power available to stop, then power removal |
| 2 | Controlled stop with power remaining available at standstill |

**Safety-related software** is divided into **SRESW** (embedded software supplied with a certified device) and **SRASW** (application software written by the integrator). Validation focuses on SRASW, including its configuration and parameters.

### Validation Lifecycle and Workflow

```mermaid
flowchart TD
    A[Risk assessment and SRS] --> B[Design and PL or SIL calculation]
    B --> C[Installation and wiring]
    C --> D[Validation plan]
    D --> E[Pre-validation checks: documents, hardware, versions, signatures]
    E --> F[Validation by analysis: circuits, fault lists, calculations]
    F --> G[Validation by testing: functional, fault injection, timing]
    G --> H{All test cases passed?}
    H -- No --> I[Nonconformance report and corrective action]
    I --> J[Impact analysis and regression tests]
    J --> G
    H -- Yes --> K[Validation report and sign-off]
    K --> L[Backup, baseline signatures, release to production]
    L --> M[Periodic proof tests and re-validation on change]
```

### Validation Planning

#### Required Inputs

- Risk assessment and the **SRS** for every safety function (trigger, logic, reaction, safe state, required PL or SIL, response time, reset, operating modes)
- Circuit diagrams, I/O lists, network topology, and addressing plan
- Safety program listing, safety signature or checksum, and parameter sets (safety controller and safety-capable drives)
- PL or SIL calculation (for example, a project file from the SISTEMA tool, a vendor safety calculator, or a spreadsheet) with component data sheets and certificates
- Manufacturer instructions for each safety device (test procedures, response times, proof test intervals)
- FMEA or fault lists for the control system
- Stop time and stopping distance data for each hazardous motion

#### Contents of a Validation Plan

| Section | Content |
| --- | --- |
| Scope | Machine or cell boundaries, listed safety functions, operating modes covered |
| References | Standards, SRS, drawings, program and parameter versions |
| Roles | Test lead, independent reviewer, operator, safety officer, vendor support |
| Independence | Who may not validate their own design (the required degree rises with the risk reduction demanded [Inference: apply the project policy and the standard's independence tables]) |
| Test equipment | Calibrated instruments with calibration dates |
| Test cases | One or more per safety function, plus fault tests and combination tests |
| Acceptance criteria | Quantified pass and fail limits traceable to the SRS |
| Preconditions | Machine state, mode, guard positions, temperature, load, tooling |
| Failure handling | How nonconformances, retests, and deviations are managed |
| Records | Templates, storage location, version control |

#### Test Equipment

| Equipment | Use |
| --- | --- |
| Calibrated multimeter, continuity and insulation testers | Wiring, protective bonding, short-circuit and open-circuit checks |
| Digital oscilloscope or multichannel logger with differential probes | Response times, test pulses, contactor drop-out times |
| Stop-time or response-time measurement device | Machine stopping time and stopping distance |
| Test piece for the light curtain or scanner (diameter per the detection capability) | Detection capability test |
| Handheld tachometer or independent encoder | Verifying safe speed limits |
| Force and pressure measurement device | Contact force and pressure for collaborative robot applications |
| Network analyzer or the diagnostics of the engineering tool | Safety network behavior and error counters |
| Lockout/tagout equipment, barriers, signage | Protection of the testers |

### Safety Function Inventory and Traceability

Create one record per safety function and link it to test cases.

**Example**

Illustrative inventory for a robotic work cell (all values are examples only, not targets):

| ID | Safety function | Trigger | Reaction | Safe state | Required | Max response | Reset |
| --- | --- | --- | --- | --- | --- | --- | --- |
| SF-01 | Emergency stop | Any of 3 E-stop buttons | Category 1 stop (SS1, then STO) | Torque off, brakes applied | PL d | Initiate within 40 ms, standstill within 1.2 s | Manual, outside the cell |
| SF-02 | Guard door with locking | Door unlock request | SS1, unlock only after standstill | Door locked until standstill | PL d | Unlock only at confirmed standstill | Manual |
| SF-03 | Light curtain access | Beam interrupted | STO via safety PLC | Torque off | PL d | Total $T \leq 165$ ms | Manual |
| SF-04 | Safely limited speed in setup | Mode selector plus enabling device | SLS at 250 mm/s | Speed below limit, otherwise STO | PL d | Violation reaction within 50 ms | Automatic after cleared |

**Traceability matrix (excerpt)**

| SRS requirement | Test case | Method | Result reference |
| --- | --- | --- | --- |
| SF-01 shall stop all hazardous motion on any E-stop actuation | TC-01-01 to TC-01-06 | Functional test | Report section and log ID |
| SF-01 shall not restart on reset | TC-01-07 | Functional test | Report section and log ID |
| SF-01 shall detect a short between E-stop channels | TC-01-F1 | Fault injection | Report section and log ID |
| SF-03 stopping distance S shall not exceed installed distance | TC-03-T1 | Timing and distance measurement | Report section and log ID |

### Pre-Validation Checks

#### Documentation and Configuration Baseline

- The SRS, risk assessment, drawings, and calculation correspond to the installed machine revision.
- The safety program and parameter versions are the released ones. Record the **safety program signature** (the checksum or signature the safety controller reports, for example a collective signature, safety signature, or project CRC, depending on the vendor).
- Confirm that the safety program is downloaded and that the controller reports a valid, unmodified safety state. A password or access control protects the safety program.
- Device firmware versions match the versions covered by their certificates and the project documentation.

#### Hardware and Installation Inspection

| Check | Criterion |
| --- | --- |
| Device marking and certificates | Type, version, and safety rating match the design |
| Dual-channel wiring | Channels use separate conductors and are not bridged or terminated on a common point unless the design allows |
| Cable routing and protection | Safety wiring is protected against short-circuit and damage as designed (for example separate sheathing or protected routing) |
| Shield and protective earth | Terminated per instructions |
| Supply | The safety circuit supply meets the device requirements (voltage and fuse) |
| Mechanical mounting | Switches, actuators, and sensors are fixed, aligned, and tamper-resistant as designed (see the interlock requirements in the interlocking standard) |
| Safety-related network | Unique safety addresses, correct topology, no duplicate addresses |
| Labeling | E-stop labeling, reset locations, and function labels are clear |
| Temporary jumpers or bypasses | None remain from commissioning (check the bypass log) |

### Validation by Analysis

ISO 13849-2 describes validation by analysis as reviewing documents and circuits and verifying fault behavior, together with testing.

#### Circuit and Program Review

- Compare the as-built wiring with the diagrams for every safety function.
- Review the safety program against the SRS. Check each safety function's inputs, logic, reset, outputs, and fault reaction.
- Confirm that safety-related data does not depend on non-safety logic, or that any such dependence is safe by design.

**Safety program review checklist**

| Item | Check |
| --- | --- |
| Safe state on all faults | Outputs de-energize on error, passivation, or loss of communication |
| Manual and monitored reset | Reset is a distinct action (for example detecting a falling edge after a rising edge), so a stuck button does not reset |
| Startup and restart behavior | Controller STOP to RUN, power-up, download, and mode changes do not cause unexpected start |
| Standard and safety separation | No forcing, overrides, or writes from the standard program into safety logic except through defined, safe interfaces |
| Use of certified function blocks | Safety function blocks are those of the controller vendor or a certified library (for example PLCopen Safety blocks such as emergency stop, guard monitoring, two-hand control, ESPE, muting, and external device monitoring) |
| Discrepancy and timing parameters | Values match the SRS and the response time budget |
| Operating modes | Mode selection logic prevents unintended activation of reduced protection |
| Diagnostics | Faults are indicated to the operator and logged |

#### Fault Lists and Fault Exclusions

For each component, review the faults relevant to the architecture and show for each that either it is detected and a safe state reached, or it is excluded with justification. Typical faults include a short between conductors, a short to supply or ground, an open circuit, a welded or stuck contact, a loss of supply, a drift or stuck output of an electronic part, and a loss of communication.

A **fault exclusion** is permitted only where the standard allows it (for example certain mechanical failures under defined conditions or a short between conductors in a protected cable), and the justification must be documented. Fault exclusion on a component carries the condition that the conditions stay true throughout the machine life.

#### Re-checking the PL or SIL Calculation

Compare each calculated parameter with the installed hardware:

- Category, DC, and CCF score (a score of at least 65 out of 100 is the requirement in ISO 13849-1 where CCF measures are required)
- MTTFd of each channel (ISO 13849-1 caps the value used per channel at 100 years [check the edition applied])
- Mission time (20 years is the basis used in ISO 13849-1)
- Operating frequency used to derive component lifetime

For electromechanical components characterized by $B_{10d}$ (cycles until 10 % of a sample fails dangerously):

$$n_{op} = \frac{d_{op} \cdot h_{op} \cdot 3600}{t_{cycle}}$$



$$MTTF_d = \frac{B_{10d}}{0.1 \cdot n_{op}}$$

where $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day, $t_{cycle}$ is the mean time between actuations in seconds, and $n_{op}$ is actuations per year.

**Example**

A contactor with $B_{10d} = 2\,000\,000$ cycles, 220 days per year, 16 h per day, one actuation every 120 s:

- $n_{op} = \frac{220 \cdot 16 \cdot 3600}{120} = 105\,600$ actuations per year
- $MTTF_d = \frac{2\,000\,000}{0.1 \cdot 105\,600} \approx 189$ years, which is limited to 100 years for the architecture calculation

If the measured actuation rate in service is higher than assumed, the component lifetime and MTTFd are lower. Validation should confirm the operating assumption.

For a safety function made of series subsystems, the probabilities of dangerous failure add:

$$PFH_D = \sum_{i} PFH_{D,i}$$

**Example** (illustrative values)

| Subsystem | $PFH_D$ (1/h) |
| --- | --- |
| Light curtain (input) | $2.0 \times 10^{-8}$ |
| Safety PLC (logic) | $1.0 \times 10^{-8}$ |
| Drive with STO (output) | $3.0 \times 10^{-8}$ |
| **Total** | $6.0 \times 10^{-8}$ |

The total lies in the PL e / SIL 3 $PFH_D$ band, so the numerical criterion is met. The category, DC, CCF, architectural constraints, and systematic capability must still be checked separately.

### Validation by Testing

#### Test Method Matrix

| Test type | Purpose | Applied to |
| --- | --- | --- |
| Functional test | Prove the specified action occurs and the safe state is reached | Every safety function in every relevant mode |
| Fault injection | Prove fault detection and safe reaction | Sensors, wiring, logic, outputs, supply, network |
| Timing test | Prove response time and stopping time or distance | Functions with time or distance requirements |
| Reset and restart test | Prove no unexpected start-up | Every function with a reset or restart condition |
| Combination and priority test | Prove correct behavior when several functions act together | Overlapping functions, mode changes |
| Diagnostic test | Prove diagnostics detect and indicate faults | Discrepancy, test pulses, external device monitoring, error messages |
| Software test | Prove safety logic against its specification | Safety program |
| Communication test | Prove safe behavior when safety communication fails | Safety fieldbus devices |
| Parameter and configuration test | Prove stored configuration is the validated one | Safety controller, safety drives |

Run each test case under the specified conditions. Where the machine has several modes (automatic, setup, maintenance), test each safety function in every mode where it is active or where its absence could create a hazard. Test with the machine in each state (stopped, starting, running, in a cycle, during homing) because the safety function may behave differently in each.

#### Emergency Stop Tests

| Test | Expected result |
| --- | --- |
| Actuate each E-stop device separately while the machine is running | All hazardous motion stops per the specified stop category, with brakes applied where designed |
| Actuate E-stop with the machine stopped and at startup, homing, and during a program cycle | Safe state reached, no hazardous motion on release |
| Release the E-stop actuator | Machine does not restart. Reset and a separate start command are required |
| Press reset without a restart command | No motion |
| Check the latching of each device and that it needs manual action to unlatch | Device latches and stays latched |
| Verify that all hazards (all drives, pneumatic and hydraulic energy, stored energy) are brought to the safe state | Safe state for each hazard |
| Test pendant, handheld, or wireless E-stop devices | Function the same, loss of signal leads to the safe state |
| Measure the time from actuation to the safe state | Within the specified limit |

#### Interlocked Guard Tests

| Test | Expected result |
| --- | --- |
| Open the door while the hazard is active | Hazard is stopped as specified |
| Attempt to start with the door open | Start is prevented |
| Close the door without a reset (where the SRS requires a manual restart) | No automatic restart |
| Defeat attempts (tools, spare actuators, magnets, jumpers) within the coding and tamper-resistance level required | Defeat prevented or detected, consistent with the standard's measures |
| Guard locking: request unlock while the hazard is present | Door stays locked until the safe condition (standstill or timer) is confirmed |
| Guard locking: loss of power | Behavior matches the design (spring-locked or power-locked) and the risk assessment |
| Emergency release and escape release | Works, and operation of the release stops the hazard |
| Misalignment and door sag tolerance | Detection holds across the specified mechanical tolerance |

#### Light Curtain and Scanner Tests

| Test | Expected result |
| --- | --- |
| Detection capability: move the test piece through the protected field at several positions (top, middle, bottom, near the emitter and the receiver) | The output switches to the safe state at each position |
| Detection with the test piece standing still in the field | Machine cannot start while the field is occupied |
| Reset and restart behavior | As specified (manual or automatic, as justified by the risk assessment) |
| Beam blanking or muting (if used) | Active only under the specified conditions, and blanking cannot be exploited |
| Reflective surfaces and ambient light | No loss of detection |
| Scanner: protective field and warning field | Fields match the configuration, switch correctly with the active zone set |
| Safety distance | See the safety distance section |
| Verification of the position and mounting | Sensors are rigid and cannot be displaced or bypassed by reaching around, under, or over |

#### Two-Hand Control Tests

- Both actuators must be pressed within the specified time window (0.5 s is the synchronous actuation limit in ISO 13851) to start.
- Release of either actuator stops the hazard.
- Both actuators must be released before a restart.
- A single actuator held closed (taped or jammed) must not enable the machine.
- Protection against defeating with one hand, one hand and elbow, or a hand and an object is evaluated.

#### Enabling Device Tests

For a three-position enabling device:

| Position | Expected |
| --- | --- |
| 1 (released) | Motion disabled |
| 2 (middle, held) | Motion enabled, only within the permitted mode and reduced speed |
| 3 (fully pressed, panic) | Motion disabled |
| Return from 3 | Motion not re-enabled until the device is released and pressed to position 2 again |

#### Muting and Mode Selection Tests

- Muting sensors trigger in the correct sequence and within the allowed time window.
- Muting cannot be triggered by a person (test with a person-sized test object).
- Muting ends at the timeout, and a muting lamp or indicator signals the state.
- A mode selector change during motion does not enable a less protective mode without a controlled stop, and unauthorized use of the selector is prevented as designed.

#### Safe Drive Function Tests (IEC 61800-5-2)

| Function | Test and expected result |
| --- | --- |
| STO | Remove each STO channel separately and together. Torque is removed, the shaft coasts (or the brake holds), and the drive reports the STO state to the controller. A single-channel removal is detected as a discrepancy fault where designed. Restoring the STO inputs does not restart the drive |
| SS1 (Safe Stop 1) | Trigger the stop. The drive decelerates along the monitored ramp, then enters STO. Deliberately set the deceleration limit to violate the monitoring and confirm the drive falls back to STO |
| SS2 / SOS | Drive stops and holds position with torque. Applying a disturbing force within drive capability keeps position within the monitored window. Exceeding the window triggers the configured reaction |
| SLS | Run below the limit with no reaction. Command speed above the limit and confirm the configured reaction occurs, with the measured speed at reaction verified by an independent measurement |
| SDI | Command motion in the forbidden direction and confirm the reaction |
| SBC | Brake control follows the safe state. A holding torque test confirms the brake holds the specified load |
| Feedback loss | Disconnect or disturb the safe encoder signal and confirm the safe reaction |

Safe drive functions that depend on motor feedback need validated encoder wiring, polarity, and scaling. STO alone does not hold a gravity-loaded axis. Secure the load before testing.

Many drive vendors require an **acceptance test** after configuring safety functions, with a report that records the safety parameters, a checksum or signature, and the date. Use the vendor's procedure and keep the report.

#### Safety Fieldbus and Communication Tests

Safety protocols run over a "black channel" with their own error detection (for example, PROFIsafe, CIP Safety, FSoE). Validation of the safety layer confirms the configuration and the reaction to errors.

| Test | Expected result |
| --- | --- |
| Verify the unique safety address (for example F-address, safety network number, or connection ID) of each device | No duplicates, address matches the configuration |
| Remove a safety device's network cable | After the watchdog or reaction time limit, the device and the controller reach the safe state (passivation) |
| Restore the connection | Re-integration requires the specified acknowledgement and does not cause a start by itself |
| Disconnect or power-cycle the safety controller | Outputs go to the safe state and remain there |
| Controller mode change (RUN to STOP) | Safety outputs de-energize |
| Install a replacement device | Device accepts the configuration and the correct address, and a wrong or unconfigured device is refused |
| Check the configured watchdog or reaction time limit against the response time budget | Value matches the budget and the SRS |
| Check network diagnostics and error counters | No unexplained safety-layer errors |

#### Fault Injection Tests

Perform fault injection only following the validation plan, with the hazards controlled, because some faults can produce unexpected machine behavior or damage components. Faults are injected by qualified personnel using controlled means (a jumper, a lifted wire, a breakout box, or a vendor-provided test function) and the injection is removed and logged after each test.

| Fault | How injected | Expected behavior |
| --- | --- | --- |
| Short between the two channels of a dual-channel input | Temporary connection between channels | Detected by cross-fault monitoring or test pulses, safe state, fault indicated |
| Short of one channel to supply voltage | Temporary connection | Detected, safe state or lockout |
| Short of one channel to ground | Temporary connection | Safe state when the contact opens or the fault is detected, per the architecture |
| Open circuit of one channel | Lift one conductor | Safe state (the energize-to-run principle) |
| Loss of the safety circuit supply | Open the supply | Safe state, no restart on restoration without reset |
| Output contactor fails to drop out (emulated) | Open the feedback loop so the feedback contact signals "not closed" | External device monitoring detects it, restart prevented, fault indicated |
| Discrepancy between two channels | Hold one channel closed while the other opens | After the discrepancy time, fault detected, safe state |
| Sensor signal loss | Disconnect the encoder, sensor, or light curtain connection | Safe reaction as configured |
| Safety network failure | Remove a cable or switch power to a network node | Passivation and the safe state within the reaction time |
| Controller restart with a latched fault | Power cycle | Fault state persists or safe state maintained until acknowledged |
| Overspeed beyond the SLS limit | Command speed above the limit | Configured stop reaction |

Record the injection method and the observed reaction. A fault the design claims to detect but which is not detected is a nonconformance, even if the machine appears safe in that instant.

### Response Time and Stopping Performance

The time to reach the safe state is the sum of the delays in the chain. The machine also needs time to stop, and that stopping time determines how far from the hazard a person can safely be.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 250" width="900" height="250" role="img" aria-labelledby="rtTitle">
<title id="rtTitle">Safety Function Response Chain (svg_diagram)</title>
<rect x="0" y="0" width="900" height="250" fill="#ffffff" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Safety Function Response Chain (svg_diagram)</text>
<rect x="20" y="50" width="190" height="60" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="2" />
<text x="115" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Input device</text>
<text x="115" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">light curtain, E-stop</text>
<line x1="210" y1="80" x2="238" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#rtArrow)" />
<rect x="240" y="50" width="190" height="60" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="2" />
<text x="335" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Safety logic</text>
<text x="335" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">filter, scan, network</text>
<line x1="430" y1="80" x2="458" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#rtArrow)" />
<rect x="460" y="50" width="190" height="60" rx="6" fill="#fff4e5" stroke="#333333" stroke-width="2" />
<text x="555" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Output device</text>
<text x="555" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">STO input, contactor</text>
<line x1="650" y1="80" x2="678" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#rtArrow)" />
<rect x="680" y="50" width="200" height="60" rx="6" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="780" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Mechanical stop</text>
<text x="780" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">brake, coast, ramp</text>
<path d="M20,130 L20,142 L210,142 L210,130" fill="none" stroke="#333333" stroke-width="2" />
<text x="115" y="162" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">t1 (ESPE response)</text>
<path d="M240,130 L240,142 L880,142 L880,130" fill="none" stroke="#333333" stroke-width="2" />
<text x="560" y="162" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">t2 (control reaction + machine stopping time)</text>
<path d="M20,182 L20,194 L880,194 L880,182" fill="none" stroke="#333333" stroke-width="2" />
<text x="450" y="214" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">T = t1 + t2 (total time used in the safety distance calculation)</text>
</svg>

#### Safety Distance Calculation

For approach to a hazard through a protective field of ESPE, ISO 13855 gives the general form:

$$S = (K \times T) + C$$

where:

- $S$ is the minimum distance from the hazard to the detection zone (mm)
- $K$ is the approach speed (mm/s). The standard uses 2000 mm/s, and 1600 mm/s when the resulting $S$ exceeds 500 mm, with a minimum $S$ of 500 mm in that case
- $T = t_1 + t_2$ is the total stopping performance time (s). Here $t_1$ is the response time of the protective device and $t_2$ is the response time of the machine, including the safety controller, the output devices, and the stopping time
- $C$ is an additional distance for intrusion before detection. For a light curtain with detection capability $d \leq 40$ mm, $C = 8(d - 14)$ mm (not below zero). For larger detection capability the value differs (for example 850 mm for single or multiple beams in cases defined by the standard)

Apply the formula for the specific orientation of the protective field (perpendicular, parallel, or angled), because the constants differ. Confirm the current edition of the standard.

**Example**

Light curtain with $d = 30$ mm, $t_1 = 15$ ms, $t_2 = 150$ ms (safety PLC and network 40 ms, drive reaction 10 ms, measured stopping time 100 ms):

- $T = 0.015 + 0.150 = 0.165$ s
- $C = 8 \cdot (30 - 14) = 128$ mm
- $S = 2000 \cdot 0.165 + 128 = 458$ mm, which is at or below 500 mm, so $K = 2000$ mm/s applies
- If the installed distance is 520 mm, the installation passes with a margin of 62 mm

**Example**

The same curtain but with $T = 0.4$ s:

- First pass with $K = 2000$: $S = 2000 \cdot 0.4 + 128 = 928$ mm, which exceeds 500 mm
- Recalculate with $K = 1600$: $S = 1600 \cdot 0.4 + 128 = 768$ mm, which is greater than 500 mm, so the result is valid and $S = 768$ mm

#### Measuring Stopping Time and Distance

1. Measure under the **worst case**: maximum speed, maximum load, worst-case direction, and operating temperature. Brake wear and load changes alter stopping performance.
2. Trigger the safety function from the actual device (not a simulated bit) and measure from the instant of actuation to the end of hazardous motion (standstill or the end of the hazardous movement).
3. Repeat the measurement several times and use the worst value plus a margin. The size of the margin is a project decision [Inference: many projects add a margin for brake wear and measurement uncertainty, and some vendor instructions specify one].
4. Record the instrument, the resolution, the load condition, and the temperature.
5. Re-measure after brake or drive replacement, and periodically, because brake performance degrades.

#### PLC-Assisted Response Time Logging

A PLC can log the time between a stimulus and a safe-state feedback signal for convenience. The accuracy is limited by the PLC scan time and I/O update time, so use an oscilloscope or dedicated instrument for the evidence recorded in the final report.

**Example**

This Structured Text function block belongs in the standard (non-safety) program as a test aid. It measures the time between the falling edge of a normally closed safety input mirror and a safe-state feedback bit (for example the drive's STO-active status). Adapt to the target platform.

```iecst
FUNCTION_BLOCK FB_SafetyResponseLogger
VAR_INPUT
    bArm         : BOOL;            // Operator arms the measurement
    bStimulus    : BOOL;            // Standard-program mirror of the safety input (TRUE = healthy)
    bSafeStateFb : BOOL;            // Feedback that the safe state is reached (TRUE = safe state)
    tLimit       : TIME := T#200ms; // Maximum permitted response time from the SRS
END_VAR
VAR_OUTPUT
    tMeasured    : TIME;
    bPass        : BOOL;
    bDone        : BOOL;
    bTimeout     : BOOL;
END_VAR
VAR
    fbStimTrig   : F_TRIG;
    tonMeas      : TON;
    bRunning     : BOOL;
END_VAR

fbStimTrig(CLK := bStimulus);

IF NOT bArm AND NOT bRunning THEN
    bDone    := FALSE;
    bPass    := FALSE;
    bTimeout := FALSE;
END_IF;

IF bArm AND fbStimTrig.Q AND NOT bRunning THEN
    bRunning := TRUE;
    bDone    := FALSE;
    bPass    := FALSE;
    bTimeout := FALSE;
    tMeasured := T#0s;
END_IF;

tonMeas(IN := bRunning, PT := T#10s);

IF bRunning THEN
    IF bSafeStateFb THEN
        tMeasured := tonMeas.ET;
        bPass     := (tMeasured <= tLimit);
        bDone     := TRUE;
        bRunning  := FALSE;
    ELSIF tonMeas.Q THEN
        tMeasured := tonMeas.ET;
        bTimeout  := TRUE;
        bDone     := TRUE;
        bRunning  := FALSE;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

With a safe-state feedback arriving 118 ms after the stimulus and `tLimit = T#200ms`, the block reports `tMeasured = T#118ms`, `bPass = TRUE`, and `bDone = TRUE`. The reported value is quantized by the PLC cycle and I/O update time, so the true value can differ by roughly one scan plus the I/O delay. If no feedback arrives within 10 s, `bTimeout` is set and the test fails.

### Safety Software Validation

Validation of the safety program (SRASW) follows its own plan:

| Activity | Description |
| --- | --- |
| Specification review | Each safety function is specified in the SRS with inputs, outputs, logic, and fault reactions |
| Code review | An independent person reviews the program against the specification, coding rules, and the list of certified function blocks in use |
| Offline simulation or test bench | Test cases with expected outputs for each input combination and fault state. Simulation helps, but it does not replace on-machine tests |
| On-machine functional tests | Execute the test cases with the real I/O and devices |
| Boundary and negative tests | Test limits (discrepancy time, timeouts, ramp monitoring thresholds) and illegal sequences |
| Configuration management | Archive the project, signature, and parameter files with a version identifier. Compare the online program signature with the archived value |
| Protection | Safety access protection is active, and the default or commissioning password is changed |
| Modification procedure | Changes follow an impact analysis and result in re-validation of every affected function |

**Key Points**

- Do not use forced values or test bypasses in the final program. Remove them and verify the signature after the removal.
- Safety logic must not depend on the PLC scan order of standard logic.
- The behavior after STOP to RUN, power-up, and download must not create an unexpected start.

### Process Industry Safety Instrumented Function Validation

For process safety instrumented functions (IEC 61511 or ISA-84), validation is typically a **loop-by-loop end-to-end test** from the sensor to the final element, with the logic solver in its final configuration. It also checks that the trip setpoints, the valve stroke time, and the manual shutdown devices match the safety requirements.

| Item | Check |
| --- | --- |
| Sensor to final element | Simulate the process condition at the sensor and confirm the final element reaches the safe position |
| Trip setpoints and ranges | Match the SRS, including engineering unit scaling and the direction of the trip |
| Valve stroke time and fail position | Measured against the process safety time |
| Partial stroke test (if used) | Works without spurious trips and records results |
| Bypass and override management | Bypasses require authorization, are time-limited, are indicated, and are logged |
| Alarm and diagnostics | Diagnostics and fault alarms reach operators |
| Proof test procedure | Procedure is written, tested, and covers the dangerous undetected failures assumed in the calculation |

For a low-demand function with one channel (1oo1), the average probability of failure on demand is approximately:

$$PFD_{avg} \approx \frac{\lambda_{DU} \cdot T_I}{2}$$

where $\lambda_{DU}$ is the dangerous undetected failure rate and $T_I$ is the proof test interval.

**Example**

For $\lambda_{DU} = 2 \times 10^{-7}$ per hour and a proof test every 8760 h (1 year):

$$PFD_{avg} \approx \frac{2 \times 10^{-7} \cdot 8760}{2} = 8.76 \times 10^{-4}$$

This falls within the SIL 3 low-demand band ($10^{-4}$ to $<10^{-3}$) as a single-subsystem estimate. A complete calculation covers all subsystems, common cause, and proof test coverage. The simple formula assumes perfect proof testing [Inference: real proof tests may have less than 100 % coverage, which raises the effective $PFD_{avg}$].

### Robot and Collaborative Application Validation

For robot cells, validate:

- Safeguarding functions (stop on access, safely limited speed, safely limited position or workspace limits) as described in the safe drive function tests
- Stopping distance and time for each robot axis combination under maximum payload and speed, because the safeguards are placed using these values
- Reduced-speed teach mode, enabling device behavior, and E-stop behavior of the pendant
- For collaborative operation by power and force limiting, **measured contact force and pressure** at the identified contact locations, compared against the limits applied by the project (ISO/TS 15066 gives body-region limits [check the current edition and any replacement])
- Speed and separation monitoring zones and the protective separation distance with the measured stopping behavior

### Safety of the Testers and Control of Bypasses

Validation involves deliberately triggering hazards and faults, so it carries its own risk.

- Write a test procedure for each test and brief everyone involved.
- Keep people out of danger zones during stopping-distance and fault tests. Use observers and clear communication.
- Secure vertical loads and stored energy before testing STO, brake, and E-stop functions.
- Use a **bypass and jumper log**. Each temporary jumper, forced value, or disabled function is authorized, listed, and verified as removed before the final validation run.
- After any bypass is removed, repeat the affected tests, since removing a bypass can change behavior.
- Apply lockout/tagout when working on wiring, and re-energize only under a controlled procedure.
- Use only test equipment suitable for the voltage and the environment.

### Recording Results

#### Test Case Template

| Field | Content |
| --- | --- |
| Test ID | Unique identifier |
| Safety function and requirement reference | SF and SRS reference |
| Version baseline | Safety program signature, drive parameter version, device firmware |
| Preconditions | Machine mode, state, load, guard positions |
| Procedure | Numbered steps |
| Expected result | Quantified where possible |
| Actual result | Observed and measured values |
| Pass or fail | Decision |
| Tester, witness, date | Names and signatures |
| Attachments | Traces, photographs, logs |

**Example**

Excerpt for SF-02 (guard door with locking, illustrative):

| ID | Procedure | Expected result | Actual | Result |
| --- | --- | --- | --- | --- |
| TC-02-01 | Run the cell in automatic. Request door unlock | Robot decelerates to a stop (SS1). The door stays locked until standstill is confirmed | Door unlocked 0.9 s after request, after standstill | Pass |
| TC-02-02 | Door locked, attempt to start with the door unlocked and open | Start prevented | Start refused | Pass |
| TC-02-03 | Door open, close the door, no reset | No start | No start | Pass |
| TC-02-04 | Door open during motion, using the emergency release | Hazard stops, release works | Robot stopped within 0.35 s | Pass |
| TC-02-F1 | Open the guard switch channel 2 only, hold channel 1 closed | Discrepancy fault after the configured time, safe state | Fault after 2.0 s, safe state | Pass |
| TC-02-F2 | Remove the guard switch connector | Safe state, fault indicated | Safe state, message displayed | Pass |

#### Contents of the Validation Report

1. Scope, machine identification, and references (standards, SRS, drawings)
2. Configuration baseline (program signatures, parameter sets, firmware versions, device list)
3. Summary table of safety functions with required and achieved PL or SIL
4. Results of analysis (circuit review, software review, PL or SIL calculation check)
5. Test results (functional, fault injection, timing), with traces and measurements
6. Nonconformances, corrective actions, and retest results
7. Remaining risk statements and conditions of use (for example proof test intervals, brake test interval, mission time)
8. Conclusions and sign-off by the responsible persons

### Nonconformance Handling and Change Management

```mermaid
flowchart TD
    A[Test fails or deviation found] --> B[Record nonconformance]
    B --> C[Root cause analysis]
    C --> D{Cause category}
    D -- Wiring or hardware --> E[Correct installation and update drawings]
    D -- Program or parameter --> F[Change under version control]
    D -- Specification gap --> G[Revise SRS and risk assessment]
    E --> H[Impact analysis on other safety functions]
    F --> H
    G --> H
    H --> I[Re-run failed test and affected regression tests]
    I --> J{Passed?}
    J -- No --> B
    J -- Yes --> K[Update baseline signatures and documentation]
    K --> L[Approve and release]
```

**Re-validation triggers**

| Change | Minimum re-validation scope |
| --- | --- |
| Safety program modification | Every safety function affected by the change, plus regression tests for functions sharing logic or I/O |
| Safety parameter change in a drive or safety device | Affected function and timing tests |
| Replacing a safety device or drive | Function, address and configuration, timing, and fault tests for the affected function |
| Firmware update | Check the manufacturer's release notes and certificate validity, then re-test the affected functions [scope depends on the change] |
| Mechanical changes that alter stopping distance or access (new guards, tooling, payload, speed) | Stopping time and distance, safety distance, and the dependent functions |
| Network topology change | Safety communication tests and response time check |
| Brake replacement or maintenance | Brake hold test and stopping distance |

### Proof Testing and Periodic Re-Validation

Some failures are not detected by diagnostics during normal operation. **Proof tests** reveal them. Proof test content and frequency come from the device manufacturer's instructions, the PL or SIL calculation assumptions, and the risk assessment.

| Item | Typical test | Interval |
| --- | --- | --- |
| E-stop devices | Actuate and confirm the stop and the latching | Set by the risk assessment and the manufacturer's instructions [for example, at routine operator or maintenance rounds] |
| Interlocks and guard locking | Open and confirm the stop and the lock behavior | Per instructions |
| Light curtain or scanner | Test piece detection and the stopping distance check | Per instructions |
| Safety drive functions | STO and SS1 function check | Per instructions |
| Brakes | Hold torque test and stopping distance | Per the brake manufacturer, increased for heavy duty |
| Safety relays and contactors | Verify through function and external device monitoring | In use, and per instructions |
| Safety program and parameters | Compare the signatures with the baseline | After any maintenance or at fixed intervals |

For Category 2 architectures, the automatic test rate must be at least 100 times the demand rate. Operator-initiated tests may supplement automatic diagnostics only where the design allows.

### Common Pitfalls

**Key Points**

- Validating from the drawings only, without actuating the real devices
- Testing only the normal case and not the fault cases, the restart cases, or the combinations
- A stopping time measured at light load or low speed instead of the worst case
- A reset device inside the hazard zone or one that does not give a view of the whole danger zone
- A reset that acts on a pressed button instead of a defined edge, so a stuck button can reset or start
- Safety signals wired to standard I/O, or safety logic dependent on the standard program
- Duplicate or wrong safety addresses on the safety network
- Missing external device monitoring on output contactors
- Two channels terminated on the same terminal or sharing a common failure point
- Temporary jumpers or forced values left in place
- Safety program or drive parameters changed after validation without re-validation, or without a stored baseline signature
- PL or SIL calculation not updated after a component substitution or a change in cycle rate
- Assuming that STO alone secures a vertical or externally loaded axis
- No documented test procedure for proof testing in the operating instructions
- Treating vendor certificates as proof of correct installation and configuration

**Conclusion**

Safety function validation turns the safety concept into evidence. For every safety function it checks that the as-built system matches the specification, behaves as required in normal and abnormal conditions, reacts within the required time and distance, and stays under configuration control. A sound validation program is planned against a written SRS, combines analysis with on-machine functional and fault injection tests, is performed by suitably independent and qualified people, records its results against a baseline of program signatures and parameters, and is repeated whenever the system changes. Behavior, test procedures, and parameter names vary by device, manufacturer, and standard edition, so always follow the applicable standards, the manufacturer's instructions, and the project's risk assessment.

**Related Topics**

- Risk assessment and derivation of safety requirements specifications
- PL and SIL calculation methods and tools
- Safety PLC programming and PLCopen Safety function blocks
- Safety fieldbus protocols (PROFIsafe, CIP Safety, FSoE) configuration and diagnostics
- Safe drive functions and drive safety configuration
- Safety distance calculation and positioning of safeguards
- Guard interlocking, locking, and tamper resistance
- Collaborative robot safety validation and contact force measurement
- Proof test design and brake testing
- Management of change and safety software configuration management
- Functional safety documentation and CE marking technical files
- Cybersecurity considerations for safety-related control systems