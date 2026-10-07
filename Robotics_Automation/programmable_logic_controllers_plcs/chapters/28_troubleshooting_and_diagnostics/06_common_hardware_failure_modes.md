## Common Hardware Failure Modes


### Overview

A **failure mode** is the specific manner in which a component or system stops performing its required function. A **failure mechanism** is the physical, chemical, or electrical process that produces it, and a **root cause** is the underlying condition (design, installation, environment, maintenance, or operation) that allowed the mechanism to act. In PLC systems, hardware failure modes span the controller, power supplies, I/O modules, communication hardware, wiring and terminations, field devices, enclosures, and their environment.

Most hardware problems in PLC installations are **not** the CPU failing. Field wiring, connections, sensors, output loads, power quality, and environmental conditions account for the majority of real-world faults, though the proportions depend on the plant, the age of the installation, and the maintenance practice [Inference]. Recognizing typical failure modes lets a technician form the right hypotheses quickly and lets a designer prevent them.

| Term | Meaning |
| --- | --- |
| Failure mode | How the item fails (open circuit, short circuit, drift, intermittent, stuck) |
| Failure mechanism | The process behind the failure (corrosion, thermal fatigue, electrical overstress) |
| Root cause | Why the mechanism occurred (poor installation, overload, contamination, no maintenance) |
| Failure effect | Consequence for the system (lost signal, output stuck, controller stop) |
| Detectability | Whether the failure is revealed by diagnostics, alarms, or inspection |
| Revealed failure | Detected when it occurs (for example a tripped breaker) |
| Hidden (latent) failure | Not evident until demanded (for example a failed protective device) |
| Random failure | Occurs unpredictably, characteristic of electronic components in their useful life |
| Systematic failure | Deterministic result of a design, installation, or procedural flaw |

**Key Points**

- The **effect** on the system depends on the failure mode and the design. The same component fault can be harmless in one design and hazardous in another.
- **Intermittent** failures are among the hardest to find, because they disappear when someone is watching.
- Failure rates, lifetimes, and specific behaviors are **manufacturer- and product-specific**. Values in this reference are illustrative unless attributed to a standard or datasheet.
- Safety-related conclusions require the safety documentation and qualified personnel. Do not rely on this general reference to judge the safety of a specific system.

### Reliability Fundamentals

#### The Bathtub Curve

A common model of failure rate over a population's life has three phases.

```mermaid
flowchart LR
    A["Early life (infant mortality): decreasing failure rate"] --> B["Useful life: roughly constant failure rate"]
    B --> C["Wear-out: increasing failure rate"]
    A -.-> A1["Causes: manufacturing defects, installation errors, weak parts"]
    B -.-> B1["Causes: random events, overstress, environment"]
    C -.-> C1["Causes: aging, fatigue, electrolyte loss, contact wear"]
```

- **Early life:** Defects from manufacturing or installation appear soon after commissioning. Burn-in, factory testing, and careful commissioning reduce these.
- **Useful life:** Failures occur at a roughly constant rate and are mostly random.
- **Wear-out:** Aging mechanisms dominate, and the failure rate climbs. Preventive replacement of wear items addresses this phase.

Real components do not always follow this curve, and some show little wear-out within their service life.

#### Failure Rate, MTBF, and Reliability

Under the constant failure rate assumption of the useful-life phase, with failure rate $\lambda$ (failures per unit time), the probability that an item survives to time $t$ is

$$R(t) = e^{-\lambda t}$$

and the mean time between failures for a repairable item with constant $\lambda$ is

$$MTBF = \frac{1}{\lambda}$$

**Example**

A module has $\lambda = 2 \times 10^{-6}$ failures per hour, so $MTBF = 500{,}000$ hours (about 57 years). The probability of surviving one year (8760 hours) is

$$R = e^{-2 \times 10^{-6} \times 8760} = e^{-0.01752} \approx 0.9826$$

That is roughly a 1.7 percent chance of failure in a year for that single module. **MTBF is a statistical population figure, not a predicted lifetime for an individual unit.** A 57-year MTBF does not mean a unit lasts 57 years, and published MTBFs are usually calculated under stated reference conditions (temperature, load, and prediction standard) that may not match the installation.

For a system in which every item must work (a series arrangement), failure rates add:

$$\lambda_{system} = \sum_{i=1}^{n} \lambda_i$$

Adding more modules, connectors, and devices therefore increases the chance that something in the chain fails.

#### Temperature and Life (Arrhenius Rule of Thumb)

Many electronic aging processes accelerate with temperature. A widely quoted rule of thumb is that the life of some components, such as electrolytic capacitors, roughly halves for every 10 degrees Celsius of temperature increase. Expressed as a life estimate:

$$L = L_0 \times 2^{\frac{T_0 - T}{10}}$$

where $L_0$ is the rated life at the rated temperature $T_0$, and $T$ is the actual operating temperature.

**Example**

A capacitor is rated for 10,000 hours at 85 degrees Celsius. At an internal temperature of 55 degrees Celsius:

$$L = 10{,}000 \times 2^{\frac{85-55}{10}} = 10{,}000 \times 2^{3} = 80{,}000 \text{ hours}$$

This is an approximation. Actual behavior depends on the specific component and the manufacturer's life model. It illustrates why **keeping enclosures cool** extends the life of power supplies and electronics.

### Failure Mode Categories

Electrical failure modes fall into a small number of basic types, which appear at every level.

| Basic mode | Description | Typical result |
| --- | --- | --- |
| Open circuit | Conductor or path interrupted | Signal or power lost |
| Short circuit | Unintended low-resistance path | Overcurrent, blown fuse, damaged output |
| High-resistance connection | Partial interruption (loose, corroded, or fatigued connection) | Voltage drop, heat, intermittent behavior |
| Ground fault / leakage | Unintended path to earth or another circuit | Nuisance trips, wrong readings, shock hazard |
| Drift | Slow change of characteristics | Inaccurate measurement, offsets |
| Stuck / frozen | Output or input fixed at a value | Actuator or signal does not change |
| Intermittent | Fault present only under some conditions | Unpredictable behavior |
| Degraded | Reduced performance while still operating | Reduced capacity, noise, slow response |
| Spurious operation | Function occurs without a valid demand | Unexpected motion or trip |
| Failure to operate on demand | Function does not occur when needed | Hidden hazard until tested |

### Power Supply Failures

Power problems are among the most common origins of PLC faults, and their symptoms can be unpredictable.

| Failure mode | Typical causes | Symptoms | Checks |
| --- | --- | --- | --- |
| No output | Blown fuse, tripped breaker, failed supply, loss of incoming power | Whole panel dark | Measure input and output, check protective devices |
| Low or sagging output | Overload, aging capacitors, poor input, high temperature, long or thin cables | CPU resets, modules drop out, brownout faults | Measure at the load under operating conditions |
| Excess ripple or noise | Aged electrolytic capacitors, load switching, poor filtering | Random faults, noisy analog readings | Oscilloscope at the supply output |
| Overvoltage | Regulation failure, transients, wrong tap or setting | Damaged modules, protective shutdown | Measure output and input |
| Supply cycling (hiccup) | Short circuit or overload triggering protection | Repeated restart of the supply | Disconnect loads one at a time |
| Loss of input phase (three-phase) | Blown fuse, loose terminal, utility fault | Motors overheating, drives faulting | Measure phase voltages |
| Voltage dips and interruptions | Utility events, large loads starting, weak supply | Momentary resets, lost communication | Power quality logger |
| Transients and surges | Lightning, switching of inductive loads, utility switching | Immediate damage or gradual degradation of protection components | Inspect surge protection devices, review grounding |
| Inadequate hold-up time | Small supply capacitance, slow shutdown | CPU loses data at brief interruptions | Compare hold-up rating to expected dip duration |

**Key Points**

- A power supply's "OK" LED shows that the output is present, not that it is adequate under load.
- Voltage should be measured **at the point of use**, not only at the supply terminals, since cable drop and connection resistance reduce it.
- Undersized, overloaded, or hot supplies age faster.

**Voltage drop in a supply cable**

The voltage at the load is the supply voltage minus the cable drop:

$$V_{load} = V_{supply} - I \times R_{cable}, \qquad R_{cable} = \rho \frac{2L}{A}$$

where $\rho$ is the conductor resistivity, $L$ is the one-way cable length, $A$ is the cross-sectional area, and the factor of 2 accounts for the outgoing and return conductors.

**Example**

For a copper cable ($\rho \approx 0.0175\ \Omega\,\text{mm}^2/\text{m}$) of 0.75 mm² running 50 m one way with a load of 4 A:

$$R_{cable} = 0.0175 \times \frac{2 \times 50}{0.75} \approx 2.33\ \Omega$$



$$\Delta V = 4 \times 2.33 \approx 9.3\ \text{V}$$

On a 24 V supply this leaves about 14.7 V at the load, which is far too low. This shows why long runs at low voltage need larger conductors or local power supplies. The value is an estimate at 20 degrees Celsius, and the resistance rises with temperature.

### Controller (CPU) and Backplane Failures

| Failure mode | Typical causes | Symptoms | Checks |
| --- | --- | --- | --- |
| CPU hardware failure | Age, overtemperature, overvoltage, electrical overstress | CPU faulted, does not start, no communication | Diagnostic indicators, power check, try known-good spare |
| Watchdog timeout | Excessive scan time, program loop, interrupt overload | Controller stops with a timing fault | Scan time monitoring, program review |
| Memory failure or corruption | Memory wear, power loss during write, electrical noise | Program lost or altered, checksum errors | Diagnostic buffer, restore from backup |
| Battery depletion | Aged battery, long storage | Loss of retained data or program (platform-dependent), battery-low indication | Replace per manufacturer procedure |
| Memory card failure | Wear, removal during write, contamination | Program not loading, card fault | Test card, replace, restore |
| Backplane or rack fault | Bent pins, contamination, loose module, damaged bus | Modules missing, intermittent module faults | Reseat modules, inspect connectors |
| Firmware fault | Version incompatibility, interrupted update | Unexpected behavior after update, module incompatibility | Check firmware compatibility lists |
| Overtemperature | Blocked ventilation, failed fan, high ambient | Thermal derating or shutdown, early failures | Enclosure temperature, filters, fans |
| Real-time clock drift or loss | Battery or capacitor failure | Wrong timestamps | Check and set the clock, review time synchronization |

Backplane connections are subject to **fretting corrosion**, in which tiny relative movements caused by vibration or thermal cycling wear the contact surfaces and create oxide films. The result is an intermittent high-resistance contact. Reseating the module often clears the symptom temporarily, which can mislead a technician into thinking the problem was random.

### I/O Module Failures

#### Digital Input Modules

| Failure mode | Typical causes | Symptoms |
| --- | --- | --- |
| Channel stuck ON | Failed input circuit, leakage current from a two-wire sensor, short in the field wiring | Input always true |
| Channel stuck OFF | Open field wiring, lost supply, failed input circuit, wrong sinking/sourcing type | Input never true |
| Chattering or flickering | Loose terminal, worn contact, electrical noise, marginal sensor | Erratic state changes |
| Reduced threshold or sensitivity | Aging components, low field voltage | Inputs that should be on read as off |
| Whole module inactive | Loss of module power, backplane fault, module failure | All channels dead, module fault indicator |
| Common (group) failure | Blown common fuse, lost field supply for the group | A group of inputs off together |

**Leakage current** on two-wire proximity sensors and solid-state switches can hold a high-impedance input on even when the sensor is off. A bleeder resistor across the input reduces the effect. The suitable value depends on the input's characteristics and the sensor's specifications.

#### Digital Output Modules

| Failure mode | Typical causes | Symptoms |
| --- | --- | --- |
| Blown output fuse | Overload, short circuit, inductive spike | Output LED on, load off |
| Relay contact welded | Overcurrent, high inrush, arcing, contact wear | Output remains on after the program turns it off |
| Relay contact burned or pitted | Switching inductive or high-current loads without protection, end of contact life | Intermittent operation, high contact resistance, eventual open circuit |
| Relay coil failure | Overvoltage, aging | Output does not switch |
| Transistor output failure (short) | Overcurrent, voltage spike from an inductive load | Output stuck on |
| Transistor output failure (open) | Overstress | Output never energizes |
| Excessive leakage (triac or transistor) | Aged output device, snubber leakage | Load appears partly energized when off, for example a lamp glowing or a relay chattering |
| Module thermal shutdown | Overload, insufficient ventilation | Outputs drop out under load |

**Contact life and switching inductive loads**

Mechanical relay contacts have a rated electrical life that depends strongly on the load type. Switching inductive loads (coils, solenoids, contactors) produces an arc at opening, which erodes contacts. Interrupting the current in an inductor $L$ produces a voltage

$$V = L \frac{di}{dt}$$

which can be very large when $di/dt$ is high, and it may exceed the ratings of the switching device. Protective measures include a **flyback (freewheel) diode** across DC coils, an **RC snubber** or **varistor** across AC coils, and the use of interposing relays or contactors sized for the load. Adding a flyback diode to a DC coil slows the release of the load slightly, which matters for fast-acting valves and brakes.

**Example**

A relay output rated for 100,000 operations at its rated resistive load is switching a contactor coil once every 20 seconds:

- Operations per day: $86{,}400 / 20 = 4{,}320$
- Days to reach 100,000 operations: $100{,}000 / 4{,}320 \approx 23$ days

This is an illustration of why **frequently switched loads should use solid-state outputs or interposing devices**, and why the rated life quoted in datasheets must be compared with the real duty. The real life under inductive load is usually lower than the resistive rating.

#### Analog Input Modules

| Failure mode | Typical causes | Symptoms |
| --- | --- | --- |
| Wire break or open loop | Broken conductor, loose terminal, failed transmitter | Reading at or below the lower fault limit, diagnostic message |
| Short circuit in the loop | Damaged cable, water ingress | Reading at the upper limit or an abnormal current, possible loop supply protection trip |
| Offset or gain error | Drift of module reference, temperature effects, damage | Consistently wrong reading |
| Noise | Poor shielding or grounding, nearby VFD cables, ground loops | Fluctuating reading |
| Ground loop | Multiple ground references, common-mode voltage | Offset or unstable reading, sometimes reading changes with other equipment |
| Channel overvoltage damage | Wrong wiring, surge, mixing voltage and current ranges | Dead or inaccurate channel |
| Wrong configuration | Incorrect range, wrong sensor type, wrong filter | Wrong scaling or fault indications |
| Cross-talk | Multiplexed inputs or poor isolation | Reading affected by adjacent channels |

For a 4–20 mA loop, the live-zero design means a current well below 4 mA indicates a fault such as a broken wire. A commonly used convention (NAMUR NE43) treats values below about 3.6 mA or above about 21 mA as failure signals.

**Ground loop voltage error**

If a ground potential difference $V_g$ exists between two grounding points, and a signal source and receiver share both, the resulting error current is approximately

$$I_{err} \approx \frac{V_g}{R_{loop}}$$

where $R_{loop}$ is the total resistance of the circuit containing both ground points. Isolated input modules, signal isolators, and single-point grounding of shields reduce the problem.

#### Analog Output Modules

| Failure mode | Typical causes | Symptoms |
| --- | --- | --- |
| Open loop (current output) | Broken wire, disconnected device | Output error flag, no current, actuator goes to its fail position |
| Loop resistance too high | Long cable, added devices, corrosion | Output cannot reach full current, valve does not fully open |
| Offset or drift | Aging, temperature | Position error at zero or full scale |
| Output stuck at a value | Module fault, forced value, program fault | No response to commands |
| Overload | Short circuit or wrong load | Output shutdown or current limiting |

A 4–20 mA output can only deliver its full current if the load resistance and cable resistance stay within the module's compliance voltage:

$$R_{total} \leq \frac{V_{compliance}}{I_{max}}$$

For a module with 12 V of compliance and a maximum of 20 mA, $R_{total} \leq 600\ \Omega$. Corroded terminals or excess cable resistance can push the loop past this limit, which typically shows up as an actuator that cannot reach the top of its range.

### Field Wiring and Termination Failures

Wiring and connections are among the most frequent sources of faults [Inference]. They are also sensitive to installation quality.

| Failure mode | Mechanism | Symptoms | Prevention |
| --- | --- | --- | --- |
| Loose terminal | Vibration, thermal cycling, insufficient torque, screw loosening | Intermittent signals, heating, voltage drop | Correct torque, ferrules, periodic checks, spring or push-in terminals in high-vibration areas per manufacturer guidance |
| Overtightened terminal | Excess torque | Damaged conductor or terminal | Calibrated torque tools |
| Corrosion | Moisture, chemical atmosphere, dissimilar metals | High resistance, intermittent signals | Sealed enclosures, gel-filled or coated connections, appropriate materials |
| Conductor fatigue break | Repeated flexing, vibration at a rigid point | Intermittent open circuit near the terminal or connector | Strain relief, flexible cable in moving applications, proper bend radius |
| Damaged insulation | Abrasion, heat, chemicals, rodents | Shorts, ground faults, leakage | Protection, routing, suitable cable jacket |
| Water ingress | Poor sealing, condensation | Ground faults, corrosion, erratic signals | Correct glands, breathers, drains, ingress protection rating |
| Strand cut or missing ferrule | Poor termination | Reduced conductor cross-section, intermittent contact | Proper ferrules and termination procedures |
| Wrong wire or terminal | Installation error | Non-working or misbehaving circuit | Drawing checks, loop checks |
| Poor crimp or splice | Workmanship | High resistance, later failure | Qualified tools and training |
| Connector damage | Bent or pushed-back pins, contamination, incomplete mating | Intermittent communication, lost I/O | Inspection, proper latching, cleaning |
| Inadequate shield termination | Missing or wrong shield connection | Noise pickup | Shield termination per the grounding design |
| Cable damage in cable trays and moving cables | Crushing, pulling, cable chains | Open and short circuits | Proper support and installation |

**Heat in a high-resistance connection**

A connection of resistance $R_c$ carrying current $I$ dissipates

$$P = I^2 R_c$$

**Example**

A loose terminal on a 10 A circuit has developed 0.05 Ω of contact resistance:

$$P = 10^2 \times 0.05 = 5\ \text{W}$$

Five watts concentrated in a small terminal can discolor insulation and lead to failure or fire over time. This is why thermographic inspection of energized panels is used in preventive maintenance, as long as the work follows the site's electrical safety rules.

### Communication Hardware Failures

| Failure mode | Typical causes | Symptoms |
| --- | --- | --- |
| Cable failure (copper) | Broken conductors, damaged shield, crushed cable, bad connector | Link loss, errors, intermittent communication |
| Fiber failure | Bend damage, dirty or damaged connector, fiber break, excess attenuation | Link down or high error rates |
| Connector failure | Contamination, corrosion, loose latch, damaged contact | Intermittent link, noise sensitivity |
| Port failure | Electrical overstress, damage | Dead port |
| Switch failure | Power fault, overheating, firmware error, port fault | Loss of a network segment |
| Termination fault (serial, fieldbus) | Missing, extra, or wrong termination | Reflections, unreliable communication |
| Polarity swap (RS-485 and similar) | Wiring error | No communication |
| Duplicate address | Configuration error | Conflicts, devices dropping out |
| EMI-induced errors | Unshielded cables near drives, poor grounding | Bursts of errors, retransmissions |
| Excess cable length or too many devices | Exceeding specification | Marginal communication |
| Power supply issues to network devices | Undervoltage, ripple | Intermittent dropouts |
| SFP/transceiver failure | Age, overheating, overstress | Loss of link on a fiber port |

Many communication faults present as **error counter increases** long before a complete failure. Watching CRC and frame error counters on managed switches allows problems to be found in advance.

### Field Device Failures

#### Sensors and Switches

| Device | Failure modes | Causes |
| --- | --- | --- |
| Limit switches | Contact wear, mechanical damage, misalignment, water ingress | Age, mechanical shock, environment |
| Proximity sensors (inductive, capacitive) | Damage, misalignment, target changes, leakage current, wrong sensing distance | Mechanical impact, dirt, wrong type or installation |
| Photoelectric sensors | Dirty lens, misalignment, ambient light interference, failed emitter | Contamination, vibration, aging |
| Pressure and level transmitters | Drift, clogged impulse lines or ports, diaphragm damage, electronics failure | Process fouling, over-range, aging |
| Temperature sensors (RTD, thermocouple) | Open circuit, drift, insulation degradation, wrong compensation | Vibration, thermal cycling, contamination |
| Flow meters | Fouling, air entrainment, electrode coating, electronics failure | Process conditions |
| Encoders | Damaged shaft or coupling, contaminated code disk, cable damage | Vibration, misalignment |
| Emergency stop and safety switches | Contact wear, mechanical damage, wiring faults | Age, abuse, environment |

Sensor faults often show **gradual drift** rather than sudden failure, and drift can be hard to notice when a plausible value is displayed. Cross-checking against a redundant sensor, a calculated value, or a periodic calibration check helps.

#### Actuators and Final Elements

| Device | Failure modes | Causes |
| --- | --- | --- |
| Motors | Winding insulation breakdown, bearing failure, overload, overheating, phase loss | Age, contamination, poor cooling, misalignment |
| Contactors and starters | Contact welding or wear, coil failure, chatter from low control voltage | Frequent switching, overload, low voltage |
| Solenoid valves | Coil burnout, sticking, contamination, air leakage | Overvoltage, dirt, wear |
| Control valves | Stiction, positioner failure, packing wear, seat damage | Wear, fouling |
| Pneumatic cylinders | Seal leakage, sticking, contaminated air | Age, moisture, poor filtration |
| Variable frequency drives | Overcurrent, overvoltage, overtemperature, fan failure, capacitor aging, ground fault | Load, environment, age |
| Overload relays and circuit breakers | Wrong setting, nuisance trips, failure to trip | Setting errors, aging |

**Motor bearing and winding issues** are a common source of drive and protection faults. Rising motor current, temperature, or vibration trends provide early warning.

### Enclosure and Environmental Failure Modes

The environment inside and around the panel drives many failures.

| Stressor | Effect | Typical failure modes | Mitigation |
| --- | --- | --- | --- |
| High temperature | Accelerated aging, thermal shutdown, drift | Power supply and capacitor failures, module dropouts | Ventilation, fans, filters, air conditioning, spacing, load reduction |
| Low temperature | Slow response, condensation, brittle materials | Startup failures, cracked insulation | Heaters, thermostats |
| Thermal cycling | Mechanical stress on solder joints and terminals | Fatigue cracks, loosened terminals | Stable temperature, quality connections |
| Humidity and condensation | Corrosion, leakage, insulation breakdown | Ground faults, shorted circuits | Enclosure sealing, breathers, heaters, conformal coating where appropriate |
| Dust and particulates | Insulation of heat sinks and filters, contact contamination | Overheating, clogged filters, surface leakage | Filters, positive pressure, cleaning schedule |
| Corrosive atmosphere | Corrosion of contacts, traces, and terminals | High-resistance connections, component failure | Sealed enclosures, coated boards, appropriate classes of equipment |
| Vibration and shock | Loosening, fatigue, fretting | Intermittent contacts, cracked solder joints, connector failures | Vibration-rated equipment, secure mounting, locking connectors |
| Electromagnetic interference | Induced noise and transients | Signal errors, communication faults, resets | Separation, shielding, filtering, grounding, ferrites |
| Water and chemical exposure | Ingress and material attack | Corrosion, shorts | Correct ingress protection rating, gland selection, wash-down design |
| Altitude | Reduced cooling, reduced insulation withstand | Overheating | Derating per manufacturer data |
| Pests and contamination | Chewed wires, insect nests, conductive debris | Shorts, opens | Sealed cable entries, housekeeping |

**Enclosure temperature rise**

The internal temperature rise of a sealed enclosure depends on dissipated power and the enclosure's heat transfer capacity. A common estimate is

$$\Delta T = \frac{P_{diss}}{k \times A}$$

where $P_{diss}$ is the total internal power loss, $A$ is the effective surface area, and $k$ is the heat transfer coefficient (roughly 5 to 6 W/(m²·K) for painted sheet steel in still air, as a rule of thumb; actual values depend on the material, installation, and airflow, and the enclosure manufacturer provides more reliable data).

**Example**

An enclosure with 0.9 m² of effective surface dissipates 120 W internally, with $k = 5.5$ W/(m²·K):

$$\Delta T = \frac{120}{5.5 \times 0.9} \approx 24.2\ \text{K}$$

At an ambient of 35 degrees Celsius the internal air reaches about 59 degrees Celsius, which may exceed the operating limit of some modules. Fans, heat exchangers, or larger enclosures reduce the temperature. The estimate is coarse and does not capture hot spots near heat sources.

### Electrical Stress and Protection Failures

| Failure mode | Cause | Effect | Countermeasure |
| --- | --- | --- | --- |
| Electrostatic discharge (ESD) | Handling of modules without precautions | Latent damage, early failure | ESD wrist strap, handling procedures |
| Surge damage | Lightning-induced or switching surges | Immediate failure or degraded protection components | Surge protective devices, proper grounding and bonding |
| Failed surge protector | Repeated absorption of energy | No protection at the next surge (hidden failure) | Inspect status indicators, replace per schedule |
| Ground or bonding failure | Corroded or loose bonding, missing connections | Noise, shock risk, unreliable protection | Periodic bonding checks |
| Inductive kickback | Switching coils without suppression | Output damage, noise | Flyback diodes, RC snubbers, varistors |
| Overload of protective devices | Undersized fuses, breakers, or wiring | Nuisance trips, overheating | Correct selection and coordination |
| Blown fuse | Overload or short circuit | Loss of a circuit | Find the cause before replacement, and use the specified rating |
| VFD-induced noise and bearing currents | Fast switching edges, long motor cables | Signal interference, bearing damage | Shielded motor cables, line reactors, filters, proper grounding |
| Common-mode noise | Ground potential differences | Analog and communication errors | Isolation, correct grounding |

**Never replace a fuse with a higher-rated one to stop nuisance blowing.** The rating protects the wiring and equipment, and a repeated blow indicates a fault or overload that needs investigation.

### Ageing and Wear-Out Items

| Item | Aging mechanism | Typical maintenance approach |
| --- | --- | --- |
| Electrolytic capacitors (power supplies, drives) | Electrolyte evaporation, reduced capacitance, higher ESR | Replace supplies and drives at the recommended interval, keep cool |
| Batteries | Chemical aging | Replace on schedule or on low-battery indication |
| Fans | Bearing wear, dust | Inspect, clean, and replace on schedule, monitor fan-failure alarms |
| Filters | Clogging | Clean or replace regularly |
| Relays and contactors | Contact wear | Replace by count or condition |
| Mechanical switches and pushbuttons | Contact and spring wear | Replace by condition |
| Flash memory and cards | Limited write cycles | Reduce unnecessary writes, replace per manufacturer guidance |
| Terminals | Relaxation, corrosion | Periodic inspection, retorquing where the manufacturer recommends it |
| Cable in motion (cable chains) | Fatigue | Use rated flexible cable, replace on schedule |
| LCD and backlights on HMIs | Brightness loss | Replace at end of life |
| Sealings and gaskets | Hardening, cracking | Inspect and replace |
| Touchscreens | Wear at frequently used areas | Replace, use protective films |

### Failure Effects and Detection

The consequences of a failure depend on how the hardware and program respond.

| Failure | Typical system effect | Detectable by |
| --- | --- | --- |
| Input wire break (digital, without line monitoring) | Reads as OFF, may be indistinguishable from a real OFF state | Not detectable without line monitoring or a normally-closed design |
| Input wire break (analog 4–20 mA) | Reading below the live-zero, fault indication | Module diagnostics, range check |
| Output contact welded | Load stays energized | Feedback signal comparison (commanded versus actual state) |
| Output fuse blown | Load de-energized despite command | Feedback signal, module diagnostics if available |
| Sensor drift | Slowly wrong process value | Cross-check, calibration, trending |
| Sensor stuck | Fixed value regardless of the process | Stuck-signal detection, plausibility checks |
| Communication loss | Stale or lost data | Timeout, quality flags, heartbeat |
| Power supply sag | Resets, dropouts | Supply monitoring, brownout diagnostics |

**Fail-safe design principle:** Where practical, design signals so that the most likely failures (wire break, loss of power, loss of signal) drive the system to a safe state. A common approach is the use of **normally-closed contacts and de-energize-to-trip logic** for protective inputs, because a broken wire then looks like a trip instead of a healthy signal. Which design is suitable depends on the process hazard analysis and the applicable standards.

**Example: Feedback monitoring to detect a failed output (Structured Text)**

Comparing a commanded output to its feedback detects several hardware failures at once (blown fuse, welded contact, failed contactor, wiring fault):

```st
FUNCTION_BLOCK FB_OutputFeedbackMonitor
VAR_INPUT
    Command      : BOOL;              // Commanded state of the actuator
    Feedback     : BOOL;              // Auxiliary contact or limit switch
    ConfirmTime  : TIME := T#2S;      // Allowed time for the feedback to follow
    Reset        : BOOL;
END_VAR
VAR_OUTPUT
    FailToOperate : BOOL;             // Command ON, feedback never came
    FailToRelease : BOOL;             // Command OFF, feedback stays ON (e.g. welded contact)
    AnyFault      : BOOL;
END_VAR
VAR
    tOn   : TON;
    tOff  : TON;
    Latch : BOOL;
END_VAR

tOn(IN := Command AND NOT Feedback, PT := ConfirmTime);
tOff(IN := (NOT Command) AND Feedback, PT := ConfirmTime);

IF tOn.Q OR tOff.Q THEN
    Latch := TRUE;
END_IF;

IF Reset AND NOT tOn.Q AND NOT tOff.Q THEN
    Latch := FALSE;
END_IF;

FailToOperate := tOn.Q OR (Latch AND Command AND NOT Feedback);
FailToRelease := tOff.Q OR (Latch AND (NOT Command) AND Feedback);
AnyFault      := Latch;
END_FUNCTION_BLOCK
```

**Output**

| Command | Feedback | After ConfirmTime | FailToOperate | FailToRelease |
| --- | --- | --- | --- | --- |
| TRUE | TRUE | Normal | FALSE | FALSE |
| TRUE | FALSE | Feedback missing | TRUE | FALSE |
| FALSE | TRUE | Feedback stuck on | FALSE | TRUE |
| FALSE | FALSE | Normal | FALSE | FALSE |

The confirm time must be longer than the real actuator response time, or normal operation will raise false alarms. The reaction to a latched fault (stop, alarm, or safe state) is a design decision.

### Systematic Approach to Hardware Failure Diagnosis

```mermaid
flowchart TD
    A["Symptom observed"] --> B["Make safe, record indicators and diagnostics"]
    B --> C{"Whole panel or area affected?"}
    C -- "Yes" --> D["Check incoming power, breakers, supplies, common grounding"]
    C -- "No" --> E{"One module or group of channels?"}
    E -- "Module or group" --> F["Check module power, seating, common fuse, backplane, module diagnostics"]
    E -- "Single channel" --> G["Half-split the signal path: terminal, field wiring, device"]
    G --> H{"Signal correct at the module terminal?"}
    H -- "No" --> I["Inspect wiring, terminations, field device, field supply"]
    H -- "Yes" --> J["Check channel configuration, module channel, program and forces"]
    D --> K["Confirm cause with measurement"]
    F --> K
    I --> K
    J --> K
    K --> L["Repair, verify under load, document root cause"]
    L --> M["Consider preventive action to avoid recurrence"]
```

**Quick heuristics**

- **Many things failing at once** points to a common cause: power, grounding, network, or environment.
- **One channel failing** points to that channel's field wiring, device, or module channel.
- **Intermittent** behavior points to connections, noise, temperature effects, or marginal supplies.
- **Failures that follow a mechanical event** (vibration, movement, washdown) point to connections, cables, and ingress.
- **Failures that appear when a large load starts** point to voltage dips or noise.
- **Failures that recur after replacement** point to a root cause that was not fixed, such as an overloaded output or a supply issue.

### Intermittent Failure Strategies

- Record **when** the fault occurs: time, operating state, temperature, sequence step, nearby equipment starting.
- Use **triggered traces** and event logs to capture the fault, and note the exact conditions.
- **Gently stress** suspected connections (wiggle test) only where it is safe and permitted, and note the effect.
- Use **thermal imaging** to find hot connections in energized panels, within the electrical safety rules.
- Check **voltage under load** and **voltage drop across suspect connections** while current flows.
- Look for **environmental correlation**: temperature, humidity, vibration, or wash-down cycles.
- Consider **EMI sources**: drives, welders, radio transmitters, and contactors on the same circuit.
- **Change one thing at a time** and record the result.

### Preventive Maintenance and Design Measures

| Measure | Failure modes addressed |
| --- | --- |
| Correct torque and ferrules at installation | Loose or damaged terminals |
| Periodic terminal and connection inspection, thermal imaging | High-resistance connections |
| Enclosure cooling, filters, and cleaning | Overheating, dust |
| Sealing, breathers, and heaters | Condensation, corrosion |
| Surge protection and correct bonding and grounding | Surge and noise damage |
| Voltage monitoring of supplies, with alarms | Sagging or failing supplies |
| Scheduled replacement of wear items (batteries, fans, filters, relays, aging supplies) | Wear-out failures |
| Suppression of inductive loads | Contact wear, output damage |
| Interposing relays for high-current or frequently switched loads | Output module overload |
| Line monitoring and wire-break detection | Undetected open circuits |
| Feedback monitoring of actuators | Welded, stuck, or non-operating outputs |
| Redundancy of critical components and signals | Single-point failures |
| Spares for critical modules and supplies | Long repair times |
| Condition monitoring (temperature, current, vibration, error counters) | Gradual degradation |
| Good cable selection and routing | Noise, mechanical damage |
| ESD-safe handling and training | Latent damage |
| Documented, tested backup and restore procedures | Recovery after hardware replacement |
| Periodic function tests of protective devices | Hidden failures |

**Proof testing of hidden failures**

Hidden failures need periodic testing, because nothing reveals them until a demand occurs. For a protective device with a dangerous undetected failure rate $\lambda_{DU}$ and a proof test interval $T_i$, a common simplified approximation of the average probability of failure on demand for a single channel is

$$PFD_{avg} \approx \frac{\lambda_{DU} \times T_i}{2}$$

**Example**

With $\lambda_{DU} = 1 \times 10^{-6}$ per hour and a proof test every year ($T_i = 8760$ h):

$$PFD_{avg} \approx \frac{1 \times 10^{-6} \times 8760}{2} = 4.38 \times 10^{-3}$$

Halving the test interval roughly halves the PFD. This simplified formula assumes perfect proof tests and ignores common-cause failures, repair times, and other factors. Safety integrity calculations for real systems must follow IEC 61508 or IEC 61511 methods and manufacturer safety data.

### Failure Analysis and Record Keeping

Preserving and analyzing failed parts helps prevent repeats.

- **Photograph** the failed item and its surroundings before disturbing it.
- **Retain the failed part** where useful for the vendor's failure analysis, especially for repeated failures or warranty claims.
- **Record** installation date, operating hours, environment, and the operating conditions at failure.
- Look for **discoloration, burn marks, swollen capacitors, corrosion, cracks, and moisture** as clues to the mechanism.
- Apply a **root cause method** such as 5 Whys or a fishbone diagram, and continue until a controllable cause is found.
- Keep a **failure log** by asset type so that recurring problems and lifetimes become visible.
- Feed findings into **preventive maintenance plans, spares planning, design standards, and training**.

**Example: Failure record**

| Field | Example entry |
| --- | --- |
| Asset and tag | DO module, slot 5, channel 3 (valve XV-520 solenoid) |
| Date and operating hours | Installed 2 years earlier |
| Failure mode | Output stuck on (relay contact welded) |
| Mechanism | Contact welding from inrush current with no suppression |
| Root cause | Solenoid coil switched directly with no flyback protection, frequent cycling |
| Corrective action | Replaced module, added interposing relay with suppression |
| Preventive action | Review other DC coil outputs for suppression, add to design standard |

### Common Mistakes and Best Practices

| Common mistake | Consequence | Best practice |
| --- | --- | --- |
| Replacing a failed part without finding the cause | Repeat failure | Root cause analysis before or with the repair |
| Assuming the CPU is the problem | Wasted time and cost | Check power, wiring, and field devices first |
| Trusting "OK" LEDs | Marginal supplies and channels missed | Measure under load and use diagnostics |
| Ignoring environment and enclosure temperature | Early aging and dropouts | Monitor and manage temperature, dust, and humidity |
| Using a higher-rated fuse to stop blowing | Damage and fire risk | Find and fix the overload or fault |
| Driving inductive loads directly without suppression | Damaged outputs and noise | Flyback diodes, snubbers, interposing relays |
| Skipping torque and ferrules | Loose connections and intermittent faults | Follow termination standards and inspect |
| Not testing hidden failures | Protection fails on demand | Scheduled proof tests and function tests |
| Neglecting batteries, fans, and filters | Avoidable wear-out failures | Maintenance schedule with tracking |
| Fitting spares with mismatched firmware or configuration | Extended downtime | Keep spares matched and documented |
| Skipping ESD precautions | Latent failures | ESD-safe handling and storage |
| Not preserving evidence of failures | Lost learning | Photograph, log, and retain failed parts |
| No wire-break detection on critical digital inputs | Undetected open circuits | Line monitoring or fail-safe (normally-closed) design where suitable |

### Hardware Failure Readiness Checklist

- Power supplies sized with margin, monitored, and protected, with replacement intervals defined
- Enclosure temperature, filtering, sealing, and cleaning managed
- Terminations made and inspected to standard (torque, ferrules, strain relief)
- Surge protection, grounding, bonding, and shielding designed and periodically verified
- Inductive loads suppressed and high-duty loads driven through suitable interfaces
- Module and channel diagnostics enabled, with wire-break and short detection where available
- Actuator feedback monitored to detect failure to operate or release
- Critical signals designed to fail safe, with redundancy where the risk requires it
- Wear items (batteries, fans, filters, relays, aging supplies) tracked and replaced on schedule
- Protective devices proof-tested at defined intervals
- Critical spares available, matched in firmware, and stored correctly
- Communication health monitored (error counters, link status)
- Failure records, root cause analyses, and lessons learned maintained
- Backups and restore procedures ready for hardware replacement

### Conclusion

Hardware failure modes in PLC systems follow a small set of recurring patterns (open circuits, short circuits, high-resistance connections, drift, stuck or welded elements, and intermittent behavior) applied across power supplies, controllers, I/O modules, wiring, communication hardware, field devices, and the environment. Most trouble originates outside the CPU, in power quality, terminations, field devices, output loads, and thermal and environmental stress. Effective practice combines understanding of mechanisms (heat accelerates aging, inductive loads erode contacts, vibration loosens connections), diagnostics that detect failures early (line monitoring, feedback comparison, error counters, supply monitoring), design that drives failures toward safe states, preventive maintenance of known wear items, proof testing of hidden failures, and disciplined root cause analysis so that each failure improves the next design and maintenance plan.

**Next Steps**

- Build a failure mode reference sheet for the hardware families installed on your site, linked to the manufacturer's documentation
- Survey a panel for thermal, termination, grounding, and suppression weaknesses, and log findings
- Add actuator feedback monitoring and signal quality checks to a sample program
- Start a failure log by asset type and review it periodically for recurring causes

**Related Topics**

- Systematic troubleshooting methodology
- Using status indicators and diagnostic displays
- Fault codes and error handling
- Power quality, grounding, and shielding
- Electrical noise and EMC in control panels
- Preventive and predictive maintenance for automation systems
- Fail-safe design and safety integrity (IEC 61508, IEC 61511)
- Reliability engineering (MTBF, FMEA, fault tree analysis)
- Thermal management of control enclosures
- Industrial network cabling and diagnostics
- Spare parts strategy and obsolescence management
- Root cause analysis methods