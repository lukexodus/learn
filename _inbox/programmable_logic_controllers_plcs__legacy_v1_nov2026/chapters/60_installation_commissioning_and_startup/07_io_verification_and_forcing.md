## I/O Verification and Forcing


### Purpose and Scope

**I/O verification** is the structured process of proving that every input and output point of a PLC system is wired to the correct field device, mapped to the correct address and tag, configured with the correct type and scaling, and behaves correctly in both normal and fault conditions. **Forcing** is the use of the programming software to override the value of a physical I/O point or a data element, independent of the real signal or the program logic. Forcing is a powerful commissioning tool because it allows outputs and logic paths to be exercised without the process conditions that would normally cause them, and it is also one of the most hazardous features of a PLC when misused.

I/O verification answers a layered set of questions:

| Layer | Question Answered | Typical Evidence |
| --- | --- | --- |
| Field device | Is the correct device installed at the correct location and in the correct state? | Tag plate check, P&ID and loop diagram comparison |
| Wiring and termination | Does each conductor land on the correct terminal and module channel? | Point-to-point (ring-out) check, termination inspection |
| Module and channel configuration | Is the module type, input/output type, range, filter, and diagnostic configuration correct? | Hardware configuration comparison, module diagnostics |
| Address and tag mapping | Does the physical channel correspond to the intended PLC address and symbolic tag? | I/O list comparison, online value observation |
| Program response | Does the logic respond correctly to each input, and does each output reach the intended field device? | Input actuation, output command, forcing test records |
| HMI/SCADA presentation | Does the operator see the correct tag name, status text, and alarm? | HMI comparison, alarm test |
| Fault behavior | Does the point behave as designed when a wire breaks, a module fails, or communication is lost? | Wire-break tests, fail-state tests |

I/O verification sits after power-up, firmware and software loading, and network verification, and before functional testing, interlock testing, and process commissioning. It is performed during Site Acceptance Testing (SAT), the on-site verification that follows the Factory Acceptance Test (FAT) at the vendor's facility, and a subset is repeated after module replacement or modification. Analog accuracy testing (injection at 0, 25, 50, 75, and 100 percent, calibration of instruments) is covered by loop checks and instrument calibration. This topic concentrates on point verification of discrete and analog signals, I/O mapping integrity, and the safe use of forcing.

**Key Points**

- Verify **every** I/O point individually. A module that passes diagnostics can still have a conductor on the wrong channel.
- Verify against the **I/O list and loop diagrams**, and treat the physical field device as the final truth. Resolve any disagreement between drawings and the field before changing either.
- Keep field outputs **isolated or authorized** until the output logic and interlocks are proven.
- Treat forcing as a **controlled, recorded, temporary** action. Every force must be logged, approved, and removed.
- Forcing behavior, limits, indicators, and persistence differ by manufacturer, platform, and firmware version. Confirm each behavior against the vendor documentation.

---

### Terminology

| Term | Definition |
| --- | --- |
| I/O point | A single input or output signal (one channel) between the PLC and the field. |
| I/O list | Master list of every field signal with its tag, description, type, range, module, channel, and PLC address. |
| Discrete (digital) signal | Two-state signal (ON/OFF), for example from a pushbutton, limit switch, or to a relay coil. |
| Analog signal | Continuous signal, for example 4–20 mA, 0–10 V, RTD, or thermocouple. |
| Sinking / sourcing | Describes the direction of current flow at a discrete input or output relative to the PLC module. |
| Ring-out / point-to-point check | Test confirming that a conductor runs between the intended two terminations. |
| Forcing | Overriding the value of an I/O point or data element from the programming tool. Terminology varies by vendor. |
| Force table | List of currently forced points shown by the programming tool. |
| Input force | Override of the value that the program sees for an input, regardless of the physical signal. |
| Output force | Override of the value applied to a physical output, regardless of the program logic. |
| Modify value / write value | A one-time change to a data value that the program can overwrite on the next scan. Not a force. |
| Simulation | Using a software mode or a test signal to emulate a field signal. |
| Bypass / override | Intentional disabling of an interlock or protective function, normally under a documented authorization. |
| Fail state / fault action | The state an output takes on controller stop, communication loss, or module fault (for example hold last state, de-energize, or a preset value). |
| Process image | Copy of input and output values that the CPU uses during a scan. Forces may be applied to the image, to the physical point, or both, depending on platform. |
| Wire-break (open-wire) detection | Module or program diagnostic that detects an open circuit. |
| Supervised circuit | Discrete circuit with an end-of-line device that lets a module distinguish open, short, and normal states. |
| Interposing relay | Relay between a PLC output and a load, used to isolate or increase switching capacity. |
| Punch list | Record of outstanding defects with an owner and a retest requirement. |
| Permit-to-work | Formal authorization to perform a defined task under defined safety conditions. |

---

### I/O Verification Signal Path

The raw SVG below shows where each verification activity occurs along the signal path of an input and an output.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" role="img">
<title>I/O Signal Path and Verification Points (svg_diagram)</title>
<rect x="0" y="0" width="900" height="400" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">I/O Signal Path and Verification Points (svg_diagram)</text>
<text x="20" y="62" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Input path</text>
<rect x="20" y="75" width="140" height="60" rx="6" fill="#e8f0fe" stroke="#1a56a0" />
<text x="90" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Field Device</text>
<text x="90" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">switch, sensor</text>
<rect x="195" y="75" width="140" height="60" rx="6" fill="#fff4e0" stroke="#b36b00" />
<text x="265" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cable and</text>
<text x="265" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Terminations</text>
<rect x="370" y="75" width="140" height="60" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="440" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Input Module</text>
<text x="440" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">channel and LED</text>
<rect x="545" y="75" width="140" height="60" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="615" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Process Image</text>
<text x="615" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">address and tag</text>
<rect x="720" y="75" width="150" height="60" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="795" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Program and HMI</text>
<text x="795" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">logic, status, alarm</text>
<line x1="160" y1="105" x2="195" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#io1)" />
<line x1="335" y1="105" x2="370" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#io1)" />
<line x1="510" y1="105" x2="545" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#io1)" />
<line x1="685" y1="105" x2="720" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#io1)" />
<text x="20" y="190" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Output path</text>
<rect x="20" y="203" width="150" height="60" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="95" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Program and HMI</text>
<text x="95" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">command logic</text>
<rect x="205" y="203" width="140" height="60" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="275" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Process Image</text>
<text x="275" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">address and tag</text>
<rect x="380" y="203" width="140" height="60" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="450" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Output Module</text>
<text x="450" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">channel and LED</text>
<rect x="555" y="203" width="140" height="60" rx="6" fill="#fff4e0" stroke="#b36b00" />
<text x="625" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cable, Relay,</text>
<text x="625" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Terminations</text>
<rect x="730" y="203" width="140" height="60" rx="6" fill="#e8f0fe" stroke="#1a56a0" />
<text x="800" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Final Element</text>
<text x="800" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">motor, valve, lamp</text>
<line x1="170" y1="233" x2="205" y2="233" stroke="#333333" stroke-width="2" marker-end="url(#io1)" />
<line x1="345" y1="233" x2="380" y2="233" stroke="#333333" stroke-width="2" marker-end="url(#io1)" />
<line x1="520" y1="233" x2="555" y2="233" stroke="#333333" stroke-width="2" marker-end="url(#io1)" />
<line x1="695" y1="233" x2="730" y2="233" stroke="#333333" stroke-width="2" marker-end="url(#io1)" />
<circle cx="90" cy="320" r="12" fill="#c62828" />
<text x="90" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">1</text>
<text x="108" y="325" font-family="Arial, sans-serif" font-size="11" fill="#111111">Device identity and state</text>
<circle cx="330" cy="320" r="12" fill="#c62828" />
<text x="330" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">2</text>
<text x="348" y="325" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ring-out and termination</text>
<circle cx="570" cy="320" r="12" fill="#c62828" />
<text x="570" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">3</text>
<text x="588" y="325" font-family="Arial, sans-serif" font-size="11" fill="#111111">Module LED and address</text>
<circle cx="90" cy="360" r="12" fill="#c62828" />
<text x="90" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">4</text>
<text x="108" y="365" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tag and logic response</text>
<circle cx="330" cy="360" r="12" fill="#c62828" />
<text x="330" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">5</text>
<text x="348" y="365" font-family="Arial, sans-serif" font-size="11" fill="#111111">HMI text and alarm</text>
<circle cx="570" cy="360" r="12" fill="#c62828" />
<text x="570" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">6</text>
<text x="588" y="365" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fail state and fault tests</text>
</svg>

---

### Verification Workflow Overview

```mermaid
flowchart TD
    A["Collect I/O list, loop diagrams, P&IDs, and hardware configuration"] --> B["Confirm hardware configuration matches installed modules"]
    B --> C["Permit, isolation, and safety briefing"]
    C --> D["Isolate or disable hazardous outputs"]
    D --> E["Point-to-point termination check"]
    E --> F{"Terminations correct?"}
    F -->|"No"| G["Correct wiring or drawing, log on punch list"]
    G --> E
    F -->|"Yes"| H["Verify inputs: actuate device, observe module LED, address, tag, HMI"]
    H --> I["Verify outputs: command, measure terminal, observe final element"]
    I --> J{"Point behaves as specified?"}
    J -->|"No"| K["Troubleshoot, correct, retest"]
    K --> H
    J -->|"Yes"| L["Test fail states: wire break, stop mode, module or comms loss"]
    L --> M["Record result, sign off point"]
    M --> N["Clear all forces and simulations"]
    N --> O["Reconcile as-built documents and final backup"]
```

---

### Phase 1: Preparation

#### Documents and Records

- **I/O list** at the controlled revision, with module, channel, address, tag, description, signal type, range, and engineering units for every point.
- **Loop diagrams, wiring diagrams, and terminal schedules** showing the termination of each conductor.
- **P&IDs and instrument index** showing the device identity and function.
- **Hardware configuration** of the PLC project, including module types, parameters, and channel configurations.
- **Cause-and-effect matrix and alarm list** for interlocks, trips, and alarm setpoints.
- **I/O verification procedure** with acceptance criteria, test sheets, and sign-off blocks.
- **Backup of the PLC program and configuration** at a known revision, taken before testing begins.

#### Readiness Conditions

- Power-up, firmware and software loading, and network verification are complete, and the controller reports no unresolved diagnostics.
- The online hardware configuration matches the installed modules, with no mismatch or substitute-module warnings.
- Field devices are installed, powered where required, and mechanically ready (for example valves unblocked, motors uncoupled where unexpected rotation is a hazard).
- Permits are issued, isolation or lockout/tagout is applied where needed, and operations and affected personnel are notified.
- Communication between the tester at the field device and the tester at the PLC or HMI is established (radio, telephone, or a second person at the console). Clear communication is the central control for I/O work involving two or more locations.

#### Test Equipment

| Equipment | Use |
| --- | --- |
| Digital multimeter | Continuity, voltage at terminals, and basic current checks |
| Process calibrator or loop simulator | Source and measure 4–20 mA and voltage signals |
| Jumper leads, fused where appropriate | Simulating a closed contact or shorting an input |
| Buzzer or continuity tester | Ring-out of conductors between two points |
| Radio or intercom | Coordination between field and control room |
| Laptop with engineering software | Online monitoring, forcing, and diagnostics |
| Lamp or indicator test box | Verifying outputs with loads disconnected |
| Insulation tester (with electronics disconnected) | Cable insulation, where included in the scope |

Test equipment should carry valid calibration certificates where its results form acceptance evidence, and should be rated for the area classification.

---

### Phase 2: Point-to-Point Termination Check

A **point-to-point check** (also called ring-out or wire check) proves that the conductor between a field device and its I/O terminal is connected as drawn. Where a full functional test of each signal is planned, this step can be combined with it, but a separate check catches wiring faults early and without energizing field equipment.

1. With circuits isolated, identify the conductor at the marshalling or terminal block using the wire label.
2. Verify the label against the terminal schedule and loop diagram.
3. At the field device, identify the termination and confirm continuity to the PLC-side terminal using a buzzer or multimeter. Use a ring-out method that does not require energizing the circuit.
4. Confirm polarity for polarized circuits (analog loops, DC inputs, sinking/sourcing devices).
5. Confirm shield terminations and grounding where applicable.
6. Record the result for each conductor.

**Example: Point-to-Point Record**

| Tag | Field Terminal | Marshalling Terminal | PLC Module / Channel | Label Match | Continuity | Result |
| --- | --- | --- | --- | --- | --- | --- |
| LS-101 | JB-1 / 3,4 | TB-A / 11,12 | DI-01 / Ch 5 | Yes | OK | Pass |
| SOL-205 | JB-2 / 7,8 | TB-B / 21,22 | DO-02 / Ch 3 | Yes | OK | Pass |
| PT-310 | JB-3 / 1,2 | TB-C / 31,32 | AI-01 / Ch 2 | Yes | Open on conductor 2 | Fail (loose terminal) |

Values are illustrative.

---

### Phase 3: Isolating Hazardous Outputs

Before any output is commanded, protect people and equipment from unintended motion or process action.

- Open or lift the supply to motors, drives, heaters, and solenoids that are not yet released for operation, or disconnect the output wiring at the terminals.
- Where outputs cannot be physically isolated, use a dedicated output power group that is kept off until authorized.
- Verify that emergency stop and safety circuits operate independently of the PLC as designed, and do not defeat them to make testing easier.
- Check that rotating equipment is uncoupled or personnel are clear when a test requires actual operation.
- Check the **fail state** of each output module (hold last state, de-energize, or preset value) before the controller is switched between modes, since a stop transition can change the output.
- Apply the site's permit-to-work and lockout/tagout rules before opening process connections or working on energized circuits.

Many output tests can be done with the load disconnected and the voltage at the module or marshalling terminal measured. The load is reconnected for a functional test only once the output logic and interlocks are proven.

---

### Phase 4: Discrete Input Verification

For each discrete input:

1. Confirm that the tag, location, and service match the I/O list.
2. Confirm that the device is in a known state (for example, valve closed, guard closed, pushbutton released).
3. Observe the module channel LED and the PLC input address or tag online. Confirm that the state matches the physical state.
4. **Actuate** the field device (press the button, move the switch, trigger the proximity sensor, or move the valve to the limit). Confirm that the LED, the address, the tag, and the HMI all change.
5. Return the device to its initial state and confirm the reverse change.
6. Confirm the **logic sense**. A normally closed contact in the field is TRUE when healthy, so its state in the program should be interpreted consistently with the design (for example an emergency stop wired normally closed reads TRUE when not pressed).
7. Confirm HMI text, color, and alarm priority for each state.
8. If the circuit is supervised, simulate a wire break and a short, and confirm the module diagnostic and program response.

**Example: Discrete Input Test Sheet**

| Tag | Address | Initial State | Actuated State | LED | PLC Tag | HMI | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| LS-101 (Gate closed) | %I0.5 | FALSE | TRUE | OK | OK | OK | Pass |
| ES-001 (E-stop, NC) | %I0.0 | TRUE | FALSE when pressed | OK | OK | Wrong text | Fail (HMI text) |
| PB-210 (Start) | %I0.1 | FALSE | TRUE | OK | OK | OK | Pass |

Address notation is illustrative and differs by platform.

#### Simulating an Input

When the real device cannot yet be operated, simulate the condition at the lowest practical level:

1. **Best:** operate the actual device or apply a real stimulus.
2. **Good:** simulate at the field termination (for example, jumper a contact or short a proximity sensor output), which proves the wiring and the module.
3. **Acceptable for logic testing only:** force the input from software, which proves the program but not the wiring or the module.

Document which method was used, since the evidential value differs.

---

### Phase 5: Discrete Output Verification

For each discrete output:

1. Confirm that the tag, location, and service match the I/O list.
2. Confirm the load is in a safe state to be operated (guarded, clear, or disconnected).
3. Command the output through the intended path. In order of preference, use the HMI command or program logic, then a controlled write to the output tag, and last, a force.
4. Observe the module channel LED, measure the voltage at the output terminal or the load, and observe the field device (relay pulls in, solenoid actuates, lamp lights, contactor closes).
5. Remove the command and confirm that the output de-energizes.
6. Confirm any **feedback** signal (running, open/closed limit, contactor auxiliary contact) and the program's response, including feedback-failure alarms.
7. Confirm interlocks and permissives prevent operation when the conditions are not met, and allow it when they are.
8. Confirm the **fail state** and the de-energized state against the design, particularly for equipment that must fail safe.

**Example: Discrete Output Test Sheet**

| Tag | Address | Command Method | Terminal Voltage | Field Result | Feedback | Result |
| --- | --- | --- | --- | --- | --- | --- |
| SOL-205 | %Q0.3 | HMI command | 24.0 V | Valve opened | Limit OK | Pass |
| MTR-101 contactor | %Q0.5 | HMI command | 24.0 V | Contactor closed | Aux contact OK | Pass |
| LAMP-HH | %Q0.7 | Force | 0 V | No lamp | n/a | Fail (module channel fuse blown) |

Values are illustrative.

#### Relay Outputs, Transistor Outputs, and Load Verification

- **Relay outputs:** confirm the contact rating against the load (voltage, current, inductive or resistive), and use suppression for inductive loads where the design requires it.
- **Transistor (solid-state) outputs:** measure under load, because leakage current in the off state can keep sensitive loads partly energized and an unloaded measurement can mislead. Verify that the output type (sinking or sourcing) matches the load wiring.
- **Interposing relays:** verify the coil and the contacts separately, and confirm the load is switched by the intended contact.
- **Output group fusing and diagnostics:** confirm that group fuses are intact and that the module reports short-circuit or overload diagnostics correctly.

---

### Phase 6: Analog I/O Point Verification

This section covers the **mapping and basic response** of analog points. Accuracy testing and calibration are part of loop checks and instrument calibration.

#### Analog Input Point Check

1. Verify the channel configuration: signal type (4–20 mA, 0–10 V, RTD, thermocouple), range, filter, and diagnostics.
2. Inject or apply at least a low, mid, and high signal and confirm that the raw count, the scaled engineering value, and the HMI value all respond on the correct channel and tag.
3. Confirm the direction of change (an increasing signal increases the value).
4. Confirm that wire-break or out-of-range conditions produce the diagnostic and bad-quality flag defined in the design.

For a module that maps 4–20 mA to a count range $[C_{LRV}, C_{URV}]$, the expected engineering value for a raw count $C$ is:

$$EU = LRV + \frac{C - C_{LRV}}{C_{URV} - C_{LRV}}\,(URV - LRV)$$

**Example**

A level transmitter ranged 0–5 m outputs 12 mA. The module maps 4–20 mA to 0–27648 counts.

1. Fraction of span: $\frac{12 - 4}{16} = 0.5$.
2. Expected counts: $0.5 \times 27648 = 13824$.
3. Expected level: $0 + 0.5 \times 5 = 2.5$ m.

**Output**

```text
Tag                : LT-401
Injected current   : 12.00 mA
Expected raw count : 13824
Observed raw count : 13824
Expected value     : 2.50 m
Observed HMI value : 2.50 m
Result             : PASS
```

Count ranges, the use of the 4–20 mA range, and over-range behavior differ by module family, so confirm them against the module manual.

#### Analog Output Point Check

1. Confirm the channel configuration (range, fail state, loop power arrangement).
2. Command 0, 50, and 100 percent from the HMI or program, and measure the current at the marshalling terminal or the field device.
3. Observe the final element (valve travel, drive speed reference, damper position) and confirm the direction and the range of movement.
4. Confirm the fail position on loss of signal or controller stop.

For an analog output, the expected current for a command in engineering units is:

$$I_{out} = 4 + 16\,\frac{EU_{cmd} - LRV}{URV - LRV}$$

**Example**

A speed reference ranged 0–60 Hz is commanded to 15 Hz:

$$I_{out} = 4 + 16 \times \frac{15 - 0}{60 - 0} = 4 + 4 = 8\ \text{mA}$$

A measured current close to 8 mA confirms the mapping.

---

### Forcing: Concepts and Mechanisms

#### What Forcing Does

Forcing overrides a value that the PLC would otherwise determine. The common categories are:

| Category | Effect | Typical Use | Principal Risk |
| --- | --- | --- | --- |
| **Input force** | The program sees the forced value, regardless of the physical input. | Test logic when the field device is not yet available or cannot be operated. | A forced input that no longer reflects reality can defeat an interlock or hide a real fault. |
| **Output force** | The physical output takes the forced value, regardless of the program. | Test an output channel and the final element. | Unexpected equipment motion, and loss of protection if the program would normally switch the output off. |
| **Data / internal force** | A memory bit or value is held at a chosen value. | Test logic branches. | Hidden state that persists across mode changes on some platforms. |
| **Modify / write value** | A one-time write that the program may overwrite on the next scan. | Quick tests, setting initial values. | Often mistaken for forcing, and may not persist. |

Terminology and exact behavior vary by platform. On some platforms, forces are applied to the process image, on others directly to the physical module, and some distinguish between "enabling" and "setting" a force. On some platforms, forced states may remain after a mode change or a power cycle, and others clear them, depending on version and configuration. The platform's documentation is the authority.

#### Where Forcing Acts in the Scan

A simplified view of a scan cycle is: read inputs into the input image, execute the program, then write the output image to the outputs. Forces are applied at defined points relative to this cycle, as the figure below shows for a generic platform.

```mermaid
flowchart LR
    A["Physical inputs"] --> B["Input image"]
    F1["Input force"] -.->|"overrides value in image"| B
    B --> C["Program execution"]
    C --> D["Output image"]
    D --> E["Physical outputs"]
    F2["Output force"] -.->|"overrides physical output"| E
```

The consequence is that a forced **output** may override the program's computed value, so internal logic can show an output as OFF while the physical output is ON, and the reverse. An engineer reading only the program view can be misled, which is why every force must be visible in the force table and, ideally, on an indicator.

#### Risks and Hazards of Forcing

- **Defeating protective logic.** A forced input can make a trip condition invisible, and a forced output can hold equipment running through a fault.
- **Unexpected motion.** An output force, or the removal of one, can start or stop equipment without any process condition.
- **Forgotten forces.** A force left in place after commissioning is a latent defect. It can persist for years and defeat an interlock at the worst moment.
- **False test results.** Forcing an input proves logic, not wiring. Forcing an output proves the channel and the final element, but only when the physical result is observed.
- **Mode interaction.** On some platforms, forces are retained through Stop and Run transitions, or reapplied after a power cycle, which creates unexpected states at restart.
- **Scan and communication effects.** Forcing a point on a remote I/O station, or on a point used by a safety function, may be restricted or unavailable.
- **Safety controllers.** Safety-rated I/O and safety logic normally do not permit forcing in the same way as standard logic, or require specific modes, passwords, and documented authorization. Follow the vendor safety manual and the project's safety lifecycle.

---

### Forcing: Controlled Procedure

The steps below describe a generic controlled procedure. Site-specific rules take precedence.

1. **Authorize.** Obtain approval from the responsible person (for example commissioning lead and operations) for the specific points to be forced. Record the reason.
2. **Assess.** Identify what each force will do. List the equipment that can move, the interlocks that will be affected, and the personnel at risk.
3. **Secure the area.** Confirm that personnel are clear, guards are in place, and communication between the field and the engineer is established.
4. **Record the baseline.** Save the current force table (it should be empty or known) and take a backup.
5. **Apply the force deliberately.** Force one point at a time wherever possible, and note the time and the value.
6. **Observe the result.** Confirm at the field and at the PLC that the effect matches the expectation. Stop immediately if the result is unexpected.
7. **Remove the force.** Clear the force as soon as the test step is finished, and confirm that the point returns to the program-determined or physical state.
8. **Confirm the table is clear.** Check the force table, and any platform-specific force indicators, for remaining forces.
9. **Record.** Log each force, the reason, the person, the times, and the removal confirmation in the force log.

**Example: Force Log**

| No. | Tag | Address | Value Forced | Reason | Authorized By | Applied | Removed | Verified Clear |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | SOL-205 | %Q0.3 | ON | Output channel and valve stroke test | Commissioning lead | 10:12 | 10:15 | Yes |
| 2 | LS-101 | %I0.5 | ON | Gate-closed logic test, device not yet fitted | Commissioning lead | 10:40 | 11:05 | Yes |
| 3 | PS-330 | %I1.2 | OFF | Low-pressure interlock logic test | Commissioning lead and operations | 11:20 | 11:35 | Yes |

#### Alternatives to Forcing

Where possible, prefer methods that keep the program logic and protections in the loop.

| Method | Advantage |
| --- | --- |
| Operate the real device | Tests the complete signal path |
| Simulate at the field terminal (jumper, calibrator) | Tests wiring and the module, and leaves the program unmodified |
| Command through the HMI or the program's manual mode | Keeps interlocks and permissives active |
| Dedicated simulation or test mode designed into the program | Provides a controlled, visible, and interlocked way to test |
| Offline or software simulators (for example PLC simulation tools) | Allows logic testing without hardware, though it does not test the wiring |

#### Program Design Support for Commissioning

A well-designed program provides visible commissioning aids. The Structured Text example below shows a simulation override on a discrete input that is interlocked with a commissioning enable and annunciates when active. Syntax and available facilities differ across platforms.

```pascal
// Discrete input with commissioning simulation override (illustrative)
FUNCTION_BLOCK FB_DI_Sim
VAR_INPUT
    RawIn        : BOOL;   // Physical input
    SimEnable    : BOOL;   // Requested simulation
    SimValue     : BOOL;   // Simulated state
    CommissionOK : BOOL;   // Commissioning authorization (key switch or permission)
END_VAR
VAR_OUTPUT
    Value        : BOOL;   // Value used by the program
    SimActive    : BOOL;   // For HMI annunciation and force log
END_VAR

SimActive := SimEnable AND CommissionOK;

IF SimActive THEN
    Value := SimValue;
ELSE
    Value := RawIn;
END_IF;
END_FUNCTION_BLOCK
```

A program-level simulation can be restricted to a commissioning authorization, can trigger a visible alarm on the HMI whenever it is active, and can be inhibited automatically when the plant is in production mode. Safety functions should not rely on such overrides, and the design of simulation features for safety-related inputs follows the project's safety requirements.

#### Forces and Operating Modes

| Concern | What to Verify (Platform-Dependent) |
| --- | --- |
| Retention across Stop/Run | Whether forces remain when the controller is stopped and restarted |
| Retention across power cycle | Whether forces are stored in non-volatile memory and re-applied at startup |
| Visibility | Whether the controller, an indicator LED, or a system flag shows that forces are active |
| Download behavior | Whether a program download clears, keeps, or rejects existing forces |
| Remote I/O and network I/O | Whether forces can be applied to points on remote stations, and how they behave on communication loss |
| Safety I/O | Whether forcing is permitted at all, and under what conditions |
| Capacity | Whether there is a limit on the number of forced points |

Test these behaviors on a non-critical point during commissioning, so that the actual behavior of the installed platform is known before it matters.

---

### Counting and Documenting I/O

A reconciliation of the I/O list against the installed points prevents omissions.

| Measure | Formula |
| --- | --- |
| Verification progress | $\text{Progress} = \frac{N_{verified}}{N_{total}} \times 100\%$ |
| Spare capacity | $\text{Spare} = \frac{N_{spare}}{N_{total}} \times 100\%$ |
| Module channel utilization | $\text{Utilization} = \frac{N_{used}}{N_{channels}} \times 100\%$ |

**Example**

A project has 480 I/O points, of which 432 have passed verification, and the installed modules provide 560 channels:

$$\text{Progress} = \frac{432}{480} \times 100\% = 90\%$$



$$\text{Utilization} = \frac{480}{560} \times 100\% \approx 85.7\%$$

Spare capacity targets (commonly 10 to 20 percent is cited as a design practice) are a design decision.

A script can reconcile the I/O list against a test-results export, flagging unverified, failed, or duplicated points:

```python
import csv
from collections import Counter

# io_list.csv columns: tag,address,type
# results.csv columns: tag,result   (result: PASS / FAIL)

def load_rows(path):
    with open(path, newline="") as f:
        return list(csv.DictReader(f))

io_list = load_rows("io_list.csv")
results = load_rows("results.csv")

planned = {r["tag"] for r in io_list}
tested = Counter(r["tag"] for r in results)
status = {r["tag"]: r["result"].strip().upper() for r in results}

not_tested = sorted(planned - set(tested))
failed = sorted(t for t, s in status.items() if s == "FAIL")
unknown = sorted(set(tested) - planned)
duplicated = sorted(t for t, n in tested.items() if n > 1)
passed = sum(1 for t in planned if status.get(t) == "PASS")

print(f"Total points : {len(planned)}")
print(f"Passed       : {passed}")
print(f"Failed       : {len(failed)} {failed}")
print(f"Not tested   : {len(not_tested)} {not_tested}")
print(f"Not in list  : {len(unknown)} {unknown}")
print(f"Duplicated   : {len(duplicated)} {duplicated}")
print(f"Progress     : {100.0 * passed / len(planned):.1f} %")
```

**Output**

```text
Total points : 6
Passed       : 4
Failed       : 1 ['PT-310']
Not tested   : 1 ['SOL-207']
Not in list  : 0 []
Duplicated   : 0 []
Progress     : 66.7 %
```

Values are illustrative.

---

### Fail-State and Fault Testing

Normal operation is only part of the verification. Each class of point should be tested for its designed response to faults.

| Test | Action | Expected Behavior |
| --- | --- | --- |
| Wire break on analog input | Lift one conductor or reduce the signal below the fault threshold | Channel diagnostic, bad-quality flag, alarm, and the programmed fallback |
| Wire break on supervised discrete input | Open the circuit at the end-of-line device | Diagnostic or alarm distinct from a normal state change |
| Open load on output | Disconnect the load | Output diagnostic where the module supports it |
| Short circuit on output | Not performed intentionally unless the procedure specifically allows it | Reviewed by checking fuses, protection devices, and module documentation |
| Controller Stop | Transition the controller to Stop mode | Outputs go to the configured fail state for each module |
| Controller power loss and restart | Power-cycle in a safe state | Outputs remain off until commanded, retentive data as designed |
| Module removal or failure | Remove or disable a module where hot-swap is supported and authorized | Diagnostic, alarm, and defined output behavior |
| Remote I/O communication loss | Disconnect the network to a remote station | Outputs apply the configured fault action, and the controller raises a diagnostic |
| Loss of field power | Remove the I/O field supply | Bad-quality inputs, fault diagnostics, and safe outputs |

Fault tests must be coordinated with operations and carried out when the process is in a safe state or the equipment is isolated.

---

### Verification Records

#### I/O Test Sheet Structure

A complete I/O test sheet for each point typically records:

| Field | Entry |
| --- | --- |
| Tag and description | Per I/O list |
| Module, channel, and address | Per I/O list and as found online |
| Signal type and range | Per datasheet and module configuration |
| Termination check | Pass / Fail with reference |
| Field test method | Real device / field simulation / forced |
| Observed result at module LED, PLC address, and HMI | Recorded values |
| Interlock and alarm verification | Pass / Fail / Not applicable |
| Fail-state verification | Pass / Fail / Not applicable |
| Tester, witness, and date | Names and signatures |
| Punch list reference | If a defect was found |

#### Handover Criteria

I/O verification is complete when:

- Every point on the I/O list has a signed result, or a documented exception with an owner.
- The online hardware configuration matches the installed modules, and no diagnostics remain unresolved.
- All forces, simulations, bypasses, and temporary jumpers are cleared, or are formally recorded and authorized.
- Differences between drawings and the as-built wiring have been marked up and the drawings updated.
- Failed points have been corrected and retested.
- The final program backup and force table snapshot (showing no forces) are stored under revision control.

---

### Common Faults and Troubleshooting

| Symptom | Likely Causes | Corrective Action |
| --- | --- | --- |
| Input LED responds but the tag does not change | Wrong address mapping, tag assigned to a different channel, force active on the tag | Compare the I/O list, the hardware configuration, and the program tag; check the force table |
| Tag changes but the module LED does not | Input forced in software, simulation active in the program, wrong tag being observed | Clear forces and simulations, and confirm the observed address |
| Input responds on the wrong tag | Conductor on the wrong channel, I/O list error, offset in addressing | Ring out the conductor, correct the wiring or the I/O list, and update the drawings |
| Input always ON or always OFF | Open or short circuit, wrong sinking/sourcing wiring, failed device, no field supply | Measure at the terminals, verify the wiring type, and check the field supply |
| Output LED on but no field voltage | Open circuit, blown channel fuse, output group supply missing, relay contact fault | Measure at the terminal, check fuses and group power |
| Field voltage present but load does not operate | Load fault, wrong terminal, interposing relay coil not wired, leakage in off state masking a fault | Measure under load, check the relay wiring and the load |
| Output stays partially energized when OFF | Leakage current of a transistor output into a high-impedance load | Add a bleeder resistor or an interposing relay as the design allows |
| Output behaves oppositely to the command | Inverted logic in the program, normally-closed field device wired as normally-open, reversed actuator action | Verify the logic sense, the device wiring, and the actuator action |
| Output ON but the program shows OFF | Output force active | Check the force table, clear the force, and confirm the physical state |
| Equipment starts when a force is removed or the mode changes | Program logic commanding the output once released, an interlock that was masked by a forced input | Review the logic and interlocks, and re-test with the force cleared |
| Analog value stuck at one value | Simulation enabled, force active, transmitter in fixed-current mode, module fault | Check the simulation flag and the force table, inspect the transmitter and the module diagnostics |
| Analog value reversed or offset | Wrong range configuration, polarity reversed, wrong scaling constants | Verify the channel configuration, the polarity, and the scaling |
| Channel diagnostic wire-break alarm at 0 mA | Open loop, loose terminal, no loop power | Check the circuit continuity and loop supply |
| Forces remain after a download or restart | The platform retains forces in non-volatile storage | Check the force table after every mode change and download, and clear the forces |
| Cannot force a point | Point on a safety module, force disabled by configuration or password, remote station restriction, platform limitation | Confirm the platform's forcing rules, access level, and configuration |
| Duplicate address warning or overlapping addresses | Hardware configuration error, two modules assigned the same address range | Correct the hardware configuration and retest the affected points |

---

### Safety and Best Practices

- Treat forcing as a **safety-relevant action**. Obtain authorization, assess the effect, and clear the area before applying a force.
- Establish reliable communication between the person at the field device and the person at the engineering station, and confirm the intended point **before** every command.
- Prefer testing with the real device or at the field terminal to proving the wiring, and use forcing only to test logic or to exercise an output deliberately.
- Force one point at a time where possible, and observe the physical result.
- Keep a force log, and review the force table at the end of every test session, at every handover, and before startup.
- Never force an input to defeat a safety device or an interlock so that equipment can run. If a temporary bypass is unavoidable, document it with a formal authorization, an expiry, and a removal check.
- Do not force or simulate safety-rated I/O unless the safety manual and the safety lifecycle procedure allow it, and use the documented procedure for safety functions.
- Verify the fail state of each output module before switching between Run and Stop modes during testing.
- Isolate or disconnect hazardous loads during output testing, and reconnect them only when the output logic and interlocks have been verified.
- Verify against the physical field device. A drawing, label, or I/O list can be wrong, and discrepancies must be resolved at the source and marked up on the as-built documents.
- Back up the program before testing and after every significant change, and confirm after testing that no program changes remain from the commissioning session beyond those that were approved.
- Make forces and simulations visible on the HMI where the platform and design allow it.
- Re-verify affected points after module replacement, rewiring, program changes, and firmware updates.
- Behavior of specific controllers, I/O modules, and forcing functions varies by manufacturer, product family, and firmware version, so confirm each step against the vendor documentation and the project procedures.

**Conclusion**

I/O verification proves, point by point, that the field, the wiring, the modules, the address map, the program, and the operator interface agree with each other and with the design, and that each point fails safely. Forcing accelerates this work by allowing logic and outputs to be exercised without live process conditions, but it removes the protection that the program normally provides. Disciplined teams therefore prefer real stimuli and field simulation, apply forces only under authorization and with a log, clear every force before handover, and keep verified records that form the baseline for functional testing, process commissioning, and later maintenance.

**Related Topics**

- Loop checks and instrument calibration
- Power-up procedures
- Firmware and software loading
- Network verification
- Interlock and cause-and-effect verification
- Emergency stop and safety circuit verification
- PLC fail-state and fault-action configuration
- Safety program change control and forcing restrictions
- Discrete I/O wiring: sinking, sourcing, and output types
- Commissioning simulation modes and program design
- Control valve and positioner commissioning
- As-built documentation and redline management