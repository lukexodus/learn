## Safety I/O Modules


### Overview

A **safety I/O module** is an input or output module designed and certified for use in a **safety-related control system**. It connects safety devices (emergency stop buttons, light curtains, safety interlock switches, safety mats, two-hand controls, safety laser scanners) to a **safety controller** (a safety PLC or a safety function in a standard PLC), and drives safety actuators (safety contactors, safe torque off inputs on drives, safety valves). Unlike a standard I/O module, a safety I/O module detects its own faults and the faults in its wiring, and moves its outputs to a defined **safe state** (normally de-energized) when a dangerous failure is detected.

Safety I/O modules exist in two main forms: modules in the controller's own backplane or remote I/O station, and **safety network nodes** that communicate over a standard industrial network using a safety protocol (for example PROFIsafe, CIP Safety, Safety over EtherCAT/FSoE, openSAFETY, or CC-Link IE Safety). The second form follows the **black channel** principle: the safety protocol adds its own error detection on top of an unmodified, non-safety transport.

**Key Points**

- A safety I/O module is built with **redundant channels, cross-monitoring, and diagnostics**, so that a single internal fault does not cause the loss of a safety function.
- Safety performance is expressed with **Safety Integrity Level (SIL)** per IEC 61508/IEC 62061, or **Performance Level (PL)** and **Category** per ISO 13849-1. Both describe how much the risk is reduced by the safety function.
- A safety function includes a sensor, a logic solver, and an actuator. The certification of one module does not make the whole function safe.
- Safety network protocols detect corruption, repetition, loss, delay, insertion, masquerade, and addressing errors using sequence numbers, time expectation, CRCs, and connection identifiers.
- Wiring practices (dual-channel, test pulses, short-circuit detection) are part of the safety concept, and each input type has its own diagnostic coverage.
- Replacement, addressing, configuration, and validation of safety modules follow stricter rules than standard I/O. Check the module's safety manual before performing any action.
- Behavior, limits, parameter names, and terminology vary by vendor, firmware, and engineering-software version. Always verify against the device manual and the safety manual.

### Safety Concepts and Standards

#### Terminology

| Term | Meaning |
| --- | --- |
| Safety function | A function whose failure would increase the risk of injury, for example "stop the machine when the guard door opens" |
| Safe state | The condition reached when a safety function acts or a fault is detected, usually outputs OFF and energy removed |
| Dangerous failure | A failure that could prevent the safety function from acting |
| Safe failure | A failure that leads to the safe state, or does not affect the function |
| Diagnostic coverage (DC) | Fraction of dangerous failures that are detected by diagnostics |
| Safe failure fraction (SFF) | Fraction of failures that are safe or detected dangerous failures |
| Hardware fault tolerance (HFT) | Number of faults that can occur without losing the safety function |
| Proof test | Periodic test that detects hidden dangerous failures |
| Mission time | Period for which the safety function is assumed to be valid before the device is replaced |

#### Common Standards

| Standard | Scope |
| --- | --- |
| IEC 61508 | Functional safety of electrical, electronic, and programmable electronic systems (generic) |
| IEC 62061 | Functional safety of safety-related control systems for machinery (SIL based) |
| ISO 13849-1 and -2 | Safety-related parts of control systems (PL and Category based) |
| IEC 61511 | Functional safety for the process industry |
| IEC 61131-6 | Functional safety in PLCs |
| IEC 61784-3 | Functional safety fieldbus profiles |
| IEC 60204-1 | Electrical equipment of machines, including emergency stop categories |
| ISO 13850 | Emergency stop function |
| IEC 61496 | Electro-sensitive protective equipment (light curtains, scanners) |
| ISO 14119 | Interlocking devices associated with guards |

Which standard applies depends on the industry, region, and machine type. The legally required level is determined by a **risk assessment**, not by the available hardware.

#### SIL and PL

| SIL | PFH (high demand or continuous mode), per hour | PL | PFH, per hour |
| --- | --- | --- | --- |
| SIL 1 | $10^{-6}$ to $<10^{-5}$ | PL a | $10^{-5}$ to $<10^{-4}$ |
| SIL 2 | $10^{-7}$ to $<10^{-6}$ | PL b | $3\times10^{-6}$ to $<10^{-5}$ |
| SIL 3 | $10^{-8}$ to $<10^{-7}$ | PL c | $10^{-6}$ to $<3\times10^{-6}$ |
| SIL 4 | $10^{-9}$ to $<10^{-8}$ | PL d | $10^{-7}$ to $<10^{-6}$ |
|  |  | PL e | $10^{-8}$ to $<10^{-7}$ |

PFH is the **average frequency of a dangerous failure per hour**. The tabulated bands come from the standards and are summarized here. Confirm exact limits in the standard.

For low-demand safety functions (common in process industries), the **average probability of failure on demand** is used:

$$PFD_{avg} \approx \frac{\lambda_{DU} \cdot T_{proof}}{2}$$

for a single channel, where $\lambda_{DU}$ is the dangerous undetected failure rate and $T_{proof}$ is the proof-test interval. For architectures with redundancy, different formulas apply.

**Example**

A single-channel device has $\lambda_{DU} = 2\times10^{-7}\ \text{h}^{-1}$ and a proof test every year ($T_{proof} = 8760\ \text{h}$).

$$PFD_{avg} \approx \frac{2\times10^{-7}\cdot 8760}{2} = 8.76\times10^{-4}$$

This lies in the SIL 3 low-demand band ($10^{-4}$ to $<10^{-3}$) for this element alone [the SIL of a complete function requires the contribution of all elements, the architecture constraints, and systematic capability].

#### Combining Subsystems

The PFH of a safety function made of series subsystems (sensor, logic, actuator) is approximately the sum:

$$PFH_{total} \approx PFH_{sensor} + PFH_{logic} + PFH_{actuator}$$

**Example**

An emergency stop function has:

- Sensor (E-stop pushbutton with dual contacts): $PFH = 1.0\times10^{-8}\ \text{h}^{-1}$
- Logic and I/O (safety input module, logic, safety output module): $PFH = 3.0\times10^{-9}\ \text{h}^{-1}$
- Actuator (two redundant contactors with monitoring): $PFH = 4.0\times10^{-9}\ \text{h}^{-1}$

$$PFH_{total} = 1.0\times10^{-8} + 3.0\times10^{-9} + 4.0\times10^{-9} = 1.7\times10^{-8}\ \text{h}^{-1}$$

This falls within SIL 2 / PL d ($10^{-8}$ to $<10^{-7}$ per hour) for the PFH value. SIL or PL claims also depend on the architecture, diagnostic coverage, common cause failure measures, and systematic requirements. The values are illustrative, since real values come from manufacturer data.

#### Categories (ISO 13849-1)

| Category | Structure | Behavior on a fault |
| --- | --- | --- |
| B | Basic components | Fault can cause loss of the safety function |
| 1 | Well-tried components and principles | Loss of function possible, but low probability |
| 2 | Single channel with periodic test | Fault between tests can cause loss; test detects it |
| 3 | Redundant, with monitoring | A single fault does not cause loss of function; most faults detected |
| 4 | Redundant, with higher diagnostic coverage | A single fault does not cause loss, and accumulation of faults is considered |

### Safety I/O Module Architecture

A common safety module uses **two independent processing channels** that compare results, along with diagnostic hardware and a safe-state output stage.

| Block | Function |
| --- | --- |
| Dual-channel input circuitry | Two independent input paths, evaluated separately |
| Dual microcontrollers (1oo2D or 2oo2 style) | Two processors that run the same function and cross-compare results [implementation is vendor-specific] |
| Test pulse generator | Periodic pulses on the field supply to detect short circuits and cross faults |
| Output switching with read-back | Outputs are switched by two paths, and the actual state is read back to detect stuck outputs |
| Watchdog and clock monitoring | Detects processor stalls and timing faults |
| Memory protection | CRC and parity on program and data memory |
| Voltage monitoring | Detects under- and over-voltage |
| Safe-state logic | Forces outputs off on a fault |
| Safety protocol interface | Safety layer for communication, with sequence numbers and timeout |
| Isolation | Galvanic isolation of field and logic sides |

(svg_diagram) Dual-channel safety input and output structure:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320" width="900" height="320" role="img">
<title>Dual-Channel Safety I/O Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="320" fill="#ffffff" />
<text x="450" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Dual-Channel Safety I/O Architecture (svg_diagram)</text>
<rect x="20" y="110" width="120" height="100" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="80" y="150" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Safety sensor</text>
<text x="80" y="170" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">dual contacts</text>
<line x1="140" y1="135" x2="220" y2="100" stroke="#92400e" stroke-width="3" />
<line x1="140" y1="185" x2="220" y2="220" stroke="#92400e" stroke-width="3" />
<text x="180" y="105" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Ch. 1</text>
<text x="180" y="236" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Ch. 2</text>
<rect x="220" y="70" width="130" height="60" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="285" y="105" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Input path A</text>
<rect x="220" y="190" width="130" height="60" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="285" y="225" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Input path B</text>
<line x1="350" y1="100" x2="400" y2="125" stroke="#1e3a8a" stroke-width="3" />
<line x1="350" y1="220" x2="400" y2="195" stroke="#1e3a8a" stroke-width="3" />
<rect x="400" y="110" width="150" height="100" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="475" y="150" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Cross-compare</text>
<text x="475" y="168" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">and diagnostics</text>
<line x1="550" y1="160" x2="610" y2="160" stroke="#166534" stroke-width="3" />
<rect x="610" y="110" width="130" height="100" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="675" y="150" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Safety protocol</text>
<text x="675" y="168" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">interface</text>
<line x1="740" y1="160" x2="790" y2="160" stroke="#111111" stroke-width="3" />
<rect x="790" y="110" width="95" height="100" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="837" y="150" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Safety</text>
<text x="837" y="168" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">controller</text>
</svg>

### Safety Input Modules

#### Supported Devices

| Device | Typical signal | Notes |
| --- | --- | --- |
| Emergency stop pushbutton | Dual NC contacts | Direct-opening contacts and latching mechanism |
| Safety interlock / guard switch | Dual NC contacts, or a coded or RFID switch with OSSD outputs | Coded sensors resist tampering |
| Safety light curtain / scanner (type 4 ESPE) | Two OSSD (Output Signal Switching Device) outputs, PNP | Self-testing outputs |
| Safety mat / edge | Four-wire short-circuit-monitored loop | Resistance or short-circuit detection |
| Two-hand control | Dual contacts with time coincidence requirement | Typically both within 0.5 s |
| Enabling device (three-position) | Dual contacts | Middle position enables; release or panic position disables |
| Mode selector, key switch | Dual contacts | May be safety-rated |
| Safety relay outputs | Contact or electronic outputs | Feedback signals |
| Safe speed or standstill monitor outputs | Digital or network | Drive-related safety function |

#### Input Wiring Types and Diagnostics

| Type | Description | Detects |
| --- | --- | --- |
| Single-channel | One wire per device | Limited fault detection, usually lower category |
| Dual-channel, equivalent | Both channels have the same switching state | Open circuit, stuck channel (discrepancy) |
| Dual-channel, complementary | One NC and one NO contact | Cross-circuits and common failures |
| Test pulse (pulsed) supply | Short low pulses on a dedicated output supply line | Short circuits to supply, cross circuits between channels |
| OSSD inputs | Two PNP outputs with internal testing | Combines internal and external diagnostics |
| Safety mat loop | Monitored by current or resistance | Short, open, and cross faults |

**Discrepancy time:** the two channels of a dual-channel input do not switch at exactly the same instant. The module allows a configurable **discrepancy time** (for example 10 ms to several seconds). If the channels disagree for longer, the module flags a discrepancy fault.

$$|t_{ch1} - t_{ch2}| \leq t_{discrepancy}$$

The value should be long enough for normal mechanical differences (for example in a heavy E-stop button) and short enough to detect a welded or failed contact quickly.

**Example**

A guard door switch with two contacts is observed to differ by up to 40 ms in normal operation. Setting the discrepancy time to 100 ms leaves a margin. A fault in one contact is then detected within 100 ms of the next state change. If the setting is too short (20 ms), nuisance faults occur. If it is too long (5 s), the system accepts a prolonged disagreement between the channels before indicating a fault.

#### Test Pulses

A module that supplies sensors from its own **test output** modulates this supply with short pulses (typically on the order of hundreds of microseconds to a few milliseconds). Each input must see the pulse of its own test output. A short to another channel's supply, or a short to 24 V, causes a mismatch, which is detected.

For correct operation:

- Do not power safety input contacts from the general 24 V supply if the safety concept relies on pulse-based cross-fault detection [follow the module manual].
- Keep the cable lengths and capacitance within the module's limits, since cable capacitance distorts pulses.
- Do not connect pulsed outputs to non-safety inputs, which may react to the pulses.

#### Input Filtering

Safety inputs have a configurable **input filter** time (also called debounce). Longer filters reduce nuisance trips from contact bounce but add to the response time of the safety function.

$$t_{resp,input} = t_{filter} + t_{module}$$

### Safety Output Modules

#### Output Types

| Output | Description | Typical use |
| --- | --- | --- |
| Single-channel P-switching (PNP) | One 24 V output | Lower categories, basic loads |
| Two-channel P/M switching | One output switches the 24 V line (P) and another switches the 0 V line (M) | Dual-channel switch-off of the load; detects stuck outputs |
| P/P dual output | Two independent P outputs wired together or to two actuators | Redundant control of two contactors |
| Safety relay output | Positive-guided relay contacts | Higher currents, galvanic isolation |
| Safe torque off (STO) via dual-channel | Two outputs to the drive's STO inputs | Removes torque without removing power |
| Safety valve outputs | Dual-channel to a safety valve | Pneumatic and hydraulic safety |

#### Output Diagnostics

- **Read-back:** the module measures the actual output voltage and compares it with the commanded state.
- **Dark test (switch-off test):** briefly switches the output off (typically less than a few hundred microseconds to a few milliseconds) to check that it responds. The load must tolerate this pulse, and the contactor coil inductance normally smooths it.
- **Short-circuit and overload detection:** limits the output current and flags the fault.
- **Cross-fault detection** between outputs.
- **Load monitoring:** some modules detect open loads, but the safety function may not depend on this unless the manual states so.

#### External Device Monitoring (EDM / Feedback Loop)

Safety contactors have **positively guided (mirror) contacts** whose normally closed state can be monitored. The EDM or feedback input reads these contacts and checks that the contactor followed the command. If a contactor welds shut, the feedback shows a contradiction, and the system prevents restart.

```mermaid
flowchart TD
    A["Safety output commands contactors OFF"] --> B{"Feedback contacts closed within monitoring time?"}
    B -- "Yes" --> C["Safe state confirmed, restart permitted"]
    B -- "No" --> D["Contactor fault detected"]
    D --> E["Latch fault, block restart"]
    E --> F["Operator or maintenance diagnoses and resets"]
```

**Example**

A contactor has a release time of 30 ms. The EDM monitoring time is set to 100 ms. After the output turns off, the feedback must close within 100 ms. If it does not, a fault is raised, and a restart is blocked until the fault is resolved. A monitoring time that is too short causes nuisance faults, and one that is too long delays the detection of a welded contact.

### Safe State and Fault Reaction

| Event | Typical module response |
| --- | --- |
| Safety function demand (E-stop pressed) | Safety logic switches the outputs off |
| Internal fault detected | Outputs switch off, module signals a diagnostic, and inputs report safe values (usually 0) |
| Field wiring fault | The affected channel is set to the safe state, with a diagnostic |
| Communication loss or timeout | Outputs go to the safe state after the **watchdog time** |
| Controller stop | Outputs go to the safe state unless the safety program continues to run independently |
| Power loss | Outputs de-energize |

The **safe state** is most often "de-energized," following the **de-energize-to-trip** principle. In some applications the safe state is energized (for example some fire suppression or certain valve actions), and the module and loads must be selected for that case.

**Safety Substitute Values:** when a safety input is faulty or the communication fails, the safety program receives the **substitute value** (nearly always 0 or FALSE) instead of stale data.

### Safety Communication

#### Black Channel Principle

The safety layer sits above the standard communication stack. The standard network (cables, switches, standard controllers) is treated as a **black channel**, assumed to introduce errors. The safety protocol detects them.

| Communication error | Typical countermeasure |
| --- | --- |
| Corruption | CRC over the safety data |
| Unintended repetition | Sequence number or consecutive counter |
| Incorrect sequence | Sequence number |
| Loss | Sequence number and timeout |
| Unacceptable delay | Time expectation (watchdog) |
| Insertion | Sequence number, connection ID |
| Masquerade | Unique addresses and authentication (safety address or signature) |
| Corruption by memory fault | Redundancy and diagnostic coverage in the safety device |

(svg_diagram) Safety layer on a standard network:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" role="img">
<title>Safety Protocol Over a Black Channel (svg_diagram)</title>
<rect x="0" y="0" width="900" height="300" fill="#ffffff" />
<text x="450" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Safety Protocol Over a Black Channel (svg_diagram)</text>
<rect x="30" y="60" width="200" height="180" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="130" y="85" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Safety controller</text>
<rect x="45" y="100" width="170" height="40" rx="4" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="130" y="125" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Safety layer (CRC, counter)</text>
<rect x="45" y="150" width="170" height="40" rx="4" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="130" y="175" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Standard network stack</text>
<rect x="45" y="200" width="170" height="30" rx="4" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="130" y="220" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Ethernet interface</text>
<rect x="320" y="110" width="260" height="80" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" stroke-dasharray="6 4" />
<text x="450" y="145" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Black channel</text>
<text x="450" y="165" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">cables, switches, standard devices</text>
<line x1="230" y1="150" x2="320" y2="150" stroke="#111111" stroke-width="3" />
<line x1="580" y1="150" x2="670" y2="150" stroke="#111111" stroke-width="3" />
<rect x="670" y="60" width="200" height="180" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="770" y="85" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">Safety I/O node</text>
<rect x="685" y="100" width="170" height="40" rx="4" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="770" y="125" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Safety layer (CRC, counter)</text>
<rect x="685" y="150" width="170" height="40" rx="4" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="770" y="175" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Standard network stack</text>
<rect x="685" y="200" width="170" height="30" rx="4" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="770" y="220" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Ethernet interface</text>
</svg>

#### Common Safety Protocols

| Protocol | Network | Notes |
| --- | --- | --- |
| PROFIsafe | PROFIBUS, PROFINET | F-address (F_Source_Address and F_Destination_Address), F-parameters (CRC length, F_WD_Time) |
| CIP Safety | EtherNet/IP, DeviceNet | Safety Network Number (SNN), connection with Requested Packet Interval and timeout multipliers |
| Safety over EtherCAT (FSoE) | EtherCAT | Safety container inside EtherCAT process data, with connection ID and watchdog |
| openSAFETY | POWERLINK, SERCOS, others | Open safety protocol |
| CC-Link IE Safety | CC-Link IE | Safety communication on CC-Link IE |
| Vendor-specific safety buses | Proprietary | Product-specific rules |

Protocol options, parameter names, and what must be set (addresses, timeouts, signatures) are protocol and vendor specific.

#### Safety Addressing and Ownership

Safety nodes need a **unique safety address** or identity, and the safety controller verifies it. This stops a wrongly connected device from taking part in a safety function.

- The address may be set by a rotary switch, DIP switch, or software tool.
- Some systems also store a **configuration signature** (checksum) that the controller compares with the module's configuration. A mismatch prevents operation.
- **Ownership** (in CIP Safety) defines which controller owns the module, and a module that is already owned must be reset before a new owner can configure it.
- On module replacement, the new module needs the same safety address, and may need the signature or configuration downloaded and the function re-validated (see the replacement section).

#### Watchdog Time and Response Time

The safety connection has a **watchdog time** (F_WD_Time in PROFIsafe, connection timeout in CIP Safety). If a valid safety message does not arrive within this time, the receiving side goes to the safe state.

The watchdog time must be longer than the worst-case delay of the network but short enough to meet the safety function's response time requirement.

**Worst-case response time** of a safety function over a network is approximately:

$$T_{resp} \approx T_{sensor} + T_{in,filter} + T_{in,net} + T_{scan} + T_{out,net} + T_{out} + T_{actuator}$$

where each term is a worst-case value (including the safety watchdog time or its share).

**Example**

| Element | Worst-case time |
| --- | --- |
| Sensor (E-stop contact opening) | 5 ms |
| Input filter | 10 ms |
| Input module processing and network transmission (including worst-case delay) | 20 ms |
| Safety controller scan | 20 ms (two times 10 ms scan, worst case) |
| Network transmission to the output module | 20 ms |
| Output module processing | 5 ms |
| Contactor release | 30 ms |

$$T_{resp} = 5 + 10 + 20 + 20 + 20 + 5 + 30 = 110\ \text{ms}$$

This total must be less than the maximum allowed response time established for the safety function. For hazards that approach a person, the required **safety distance** depends on the overall stopping time, as in ISO 13855:

$$S = K \cdot T + C$$

where $S$ is the minimum distance, $K$ is the approach speed (commonly 1600 mm/s for hand approach, 2000 mm/s in other cases [per the standard; check the applicable edition]), $T$ is the total stopping time of the machine, including the safety function's response time, and $C$ is an intrusion allowance.

**Example**

With $K = 2000\ \text{mm/s}$, a safety function response time of 110 ms, a machine stopping time of 190 ms ($T = 0.300\ \text{s}$) and $C = 850\ \text{mm}$:

$$S = 2000 \cdot 0.300 + 850 = 1450\ \text{mm}$$

The numbers are illustrative. The actual values and formula come from ISO 13855 and the sensor's certification. Reducing the response time reduces the required distance.

### Programming Safety Functions

Safety logic is created in the safety controller's engineering environment, which restricts the instruction set, data types, and memory areas, and generates a **signature** (checksum) for the safety program.

#### Typical Safety Function Blocks

| Block | Function |
| --- | --- |
| Emergency stop | Evaluates dual-channel E-stop, latches until reset |
| Safety gate / guard monitor | Evaluates door switches, with or without lock |
| Two-hand control | Time coincidence and release logic |
| Light curtain monitor | OSSD evaluation with muting and reset options |
| Muting | Temporary bypass of a protective device under defined conditions (for material transport) |
| Enabling switch | Three-position evaluation |
| Mode selector | Safe mode switching |
| Safe timer, safe counter | Safety-qualified timing and counting |
| Feedback (EDM) monitor | Checks actuator feedback |
| Safe motion blocks | Safe stop, safe limited speed, safe direction, safe position (with safe drives) |

Most vendors provide **certified function blocks** for these functions, so the engineer connects the blocks rather than writing logic from scratch. Use the certified blocks according to their manual.

#### Reset and Restart

A safety function must not restart the machine automatically after the demand ends, unless a risk assessment allows it.

| Reset type | Description |
| --- | --- |
| Manual reset | Operator presses a reset button, located where the whole danger zone is visible |
| Automatic reset | Function resets itself when the demand is removed (only if no hazard arises from the automatic restart) |
| Monitored reset | Reset button monitored for a valid pulse (falling edge, a defined press duration) to prevent a stuck or tampered button |

The **reset** (clearing the safety function after a safe-state demand) is different from a **machine start command**. After a safety reset, a separate start command is required.

**Example: Safety-Style Logic Pattern in Structured Text (Conceptual)**

Safety logic should be built from certified blocks in the safety controller's environment. The conceptual standard-PLC code below shows the **pattern** of a monitored manual reset with a latch, and it does **not** replace a certified safety function.

```pascal
FUNCTION_BLOCK FB_EStopPattern
VAR_INPUT
    Ch1_OK        : BOOL;   // channel 1 contact closed (TRUE = healthy)
    Ch2_OK        : BOOL;   // channel 2 contact closed
    ResetButton   : BOOL;
    DiscrepTime   : TIME := T#100MS;
END_VAR
VAR_OUTPUT
    SafetyOK      : BOOL;   // TRUE = outputs may be enabled
    DiscrepFault  : BOOL;
    ResetRequired : BOOL;
END_VAR
VAR
    tDiscrep      : TON;
    rtReset       : F_TRIG; // monitored reset on falling edge of the button
    Latched       : BOOL := FALSE;
END_VAR

// Discrepancy: the channels disagree for longer than the allowed time
tDiscrep(IN := (Ch1_OK <> Ch2_OK), PT := DiscrepTime);
DiscrepFault := tDiscrep.Q;

rtReset(CLK := ResetButton);

IF NOT Ch1_OK AND NOT Ch2_OK THEN
    // both channels open: valid demand, latch it
    Latched := TRUE;
ELSIF DiscrepFault THEN
    // fault: latch until channels agree again and a reset is given
    Latched := TRUE;
END_IF;

// Reset accepted only when both channels are healthy and no discrepancy
IF Latched AND rtReset.Q AND Ch1_OK AND Ch2_OK AND NOT DiscrepFault THEN
    Latched := FALSE;
END_IF;

SafetyOK      := Ch1_OK AND Ch2_OK AND NOT Latched AND NOT DiscrepFault;
ResetRequired := Latched AND Ch1_OK AND Ch2_OK;
END_FUNCTION_BLOCK
```

The logic shows the idea of dual-channel evaluation, discrepancy detection, and a monitored reset. Standard PLC code does not provide the diagnostic coverage, memory protection, or certification that safety hardware and certified blocks provide, so do not use a standard controller for a safety function unless it is a certified safety controller or runtime.

#### Separation of Safety and Standard Programs

- Safety and standard data are kept separate, and data from a standard program must not be used in a safety function without safety measures.
- Transfers from standard to safety use controlled, validated paths and are treated as non-safe inputs.
- Safety outputs may be read by the standard program for diagnostics and display, which is safe because it does not alter the safety function.
- Many safety controllers lock the safety program with a **password** and a **signature** that identifies the validated version.

### Muting and Bypass

**Muting** temporarily suspends a protective device (for example a light curtain) so material can enter a guarded area, while ensuring that a person is not exposed to the hazard. It uses at least two or four independent sensors with a defined sequence and time limits (for example per IEC 62046 or machine-specific guidance).

Key controls for muting [requirements depend on the risk assessment and standard]:

- Sensors must be arranged so a person cannot trigger the sequence unnoticed.
- The muting duration is limited by a timer.
- A muting lamp or status indication is provided.
- Override functions are controlled and logged.

**Bypass** (for commissioning, maintenance, or fault recovery) of a safety function must be controlled by a documented procedure with keyed access, time limits, and alternative protective measures. Never use a software forcing function on a safety I/O point in production.

### Module Replacement and Configuration Management

Safety modules have extra requirements when replaced.

| Step | Purpose |
| --- | --- |
| Confirm the replacement matches the catalog number and hardware/firmware revision | Safety certification and keying |
| Set the safety address or node ID | The controller verifies the identity |
| Apply configuration or let the controller download it | Parameters and signature must match |
| Reset module ownership if required | Prior ownership data may block configuration |
| Verify the safety signature or checksum | Confirms the configuration is unchanged |
| Perform a functional test of every safety function affected | Required validation after replacement |
| Update records | Maintenance log and documentation |

Many platforms allow automatic restoration of the safety configuration to a replacement module, with a requirement that the operator confirms or validates it. The extent of re-validation depends on the manufacturer's safety manual, the safety program, and the site's management-of-change procedure. A module should not be replaced under power unless the manual allows it, and removing a safety output module triggers its safe state.

### Validation and Proof Testing

#### Validation

Validation confirms that the implemented safety function meets its specification.

1. **Review the specification:** hazard, safety function, required SIL or PL, response time, safe state, reset and restart behavior.
2. **Check the hardware:** wiring against drawings, device ratings, contact types, and protective measures such as cable routing and short-circuit protection.
3. **Check the configuration:** addresses, timeouts, discrepancy times, filter times, and parameters.
4. **Test each safety function:** trigger each device and verify the correct outputs, reset, and restart behavior, including fault injection where safe (for example open one channel, or simulate a discrepancy).
5. **Measure the response time:** use test equipment to verify the real time from input change to output change.
6. **Verify the signature or checksum** and lock the safety program.
7. **Document the results** in a validation report with signatures and dates.

#### Proof Testing

Safety devices can have failures that diagnostics do not reveal. Periodic proof tests are done at an interval based on the safety calculation, and should expose these hidden failures. Test procedures come from the manufacturer's safety manual. A common requirement is to cycle every safety input and output at least once during the interval, for example by operating the E-stop, opening the guard, or interrupting the light curtain, to confirm that the output responds. Some safety manuals also require a power cycle or a module reset.

**Example**

A manual requires proof testing of an E-stop button every 12 months. The test procedure triggers the button, confirms that the output module drops, confirms that the contactors release, checks the EDM, and records the result. Components with frequent demands may be tested often enough in normal operation, though this must be assessed against the manual's statement, not assumed.

```mermaid
flowchart TD
    A["Risk assessment: hazard and required SIL or PL"] --> B["Define safety function and safe state"]
    B --> C["Select certified sensors, safety I/O, controller, and actuators"]
    C --> D["Design wiring: dual channel, test pulses, feedback"]
    D --> E["Configure addresses, timeouts, filters, and discrepancy times"]
    E --> F["Develop safety program with certified blocks"]
    F --> G["Verify calculations: PFH or PFD, response time, safety distance"]
    G --> H["Validate on the machine with functional and fault tests"]
    H --> I{"All tests pass?"}
    I -- "No" --> J["Correct design, wiring, or configuration"]
    J --> E
    I -- "Yes" --> K["Lock program, record signature, document, hand over"]
    K --> L["Proof test and manage changes over the lifecycle"]
```

### Wiring and Installation Practices

- Use **separate cables or separation** for the two channels where the safety concept demands, to avoid a single fault affecting both.
- Protect cables against short circuits and mechanical damage. Use shielded cable for long runs, and follow the grounding instructions in the module manual.
- Use the specified **power supply**, typically a PELV/SELV 24 V DC source, with the specified tolerances, and consider separate supplies for logic and field power.
- Observe overcurrent protection and fusing requirements for the module's outputs.
- Maintain **cable length limits** for test-pulse circuits, and avoid very long runs that increase capacitance.
- Keep safety wiring physically separated or marked, using distinct cable colors (commonly yellow or red for emergency stop circuits, depending on local practice).
- Do not connect unused safety inputs arbitrarily. Follow the manual (tie to the test output, or configure as unused).
- Keep spare capacity and plan for documentation, so changes do not accidentally affect safety functions.

**Common cause failures:** a single event (EMC disturbance, overvoltage, temperature, contamination) can affect both channels of a redundant system. Standards require measures against common cause failure, and ISO 13849-1 provides a scoring approach (separation, diversity, protection against overvoltage, and similar) that supports claims for categories 2, 3, and 4.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Discrepancy fault on a dual-channel input | One contact slow, welded, or broken; wiring fault; discrepancy time too short | Check both contacts and wiring, measure real timing, adjust the time within safe limits |
| Cross-circuit or short-circuit diagnostic | Pinched cable, wrong wiring between channels, pulsed supply mismatch | Inspect the cable, check which test output supplies each channel |
| Module cannot reach run or shows a safety configuration fault | Address mismatch, signature mismatch, wrong firmware, ownership conflict | Compare the configured and the actual address, reset ownership, re-download |
| Frequent spurious safety trips | Bouncing contacts, filter too short, EMC interference, loose terminals | Review the filter, check shielding, tighten the connections |
| Output will not switch on | A fault latched, reset not performed, EDM feedback open, output overload | Read diagnostics, check the reset and feedback loop, check the load |
| Contactor feedback fault | Contactor welded, wrong feedback wiring, monitoring time too short | Test the contactor contacts, check the wiring and the monitoring time |
| Safety connection timeout | Network congestion, bad cable, watchdog too short, switch problem | Check network quality, cable, and watchdog settings |
| Safety function works but response is too slow | Filter, watchdog, or scan times too long | Recalculate response time and adjust parameters, and re-validate |
| Light curtain OSSD fault | Wiring, alignment, supply, or a short between OSSD lines | Check the curtain's own diagnostics and the wiring |
| Module "safe state" after power-up | Startup test failure, undervoltage, missing field supply | Check the supply voltage and the power-up sequence |

Safety modules provide diagnostic information through LEDs, the process image, diagnostic alarms in the controller, and the engineering tool. Read the error code in the manual, because some diagnostics (for example "channel fault") point to a field problem and others (for example "internal error") point to a module replacement.

### Cybersecurity and Safety

Safety systems connected to networks can be affected by security incidents. A single compromised device could alter or disable a safety function if the protection is weak.

- Segment safety networks and restrict access.
- Use the controller's access protection and passwords for the safety program.
- Use signatures and change-detection functions to confirm that the safety program has not changed.
- Follow IEC 62443 zones and conduits, and consider IEC TR 63069 and IEC TR 63074 for the relation between security and functional safety [applicability depends on the system].
- Log and review all downloads and changes to safety configuration.

### Selection Checklist

- Required SIL or PL, and the certified rating of the module for that level.
- Safety protocol and compatibility with the safety controller and the network.
- Number and type of inputs and outputs (dual-channel, OSSD, test outputs, P/M outputs, relay outputs).
- Output current ratings and load types (contactor coils, valves, drive STO inputs).
- Diagnostic features: cross-fault detection, discrepancy settings, EDM, read-back.
- Response-time data and watchdog options, with worst-case values for calculations.
- Safety data: PFH or PFD, diagnostic coverage, proof-test interval, mission time.
- Environmental ratings: temperature, vibration, and EMC performance.
- Form factor: cabinet module or field-mounted IP67 module, and connector types.
- Configuration, replacement, and address-setting procedures that suit the site.
- Hazardous-area approvals if applicable, and any applicable regional approvals.
- Availability of certified function blocks and engineering tools.
- Vendor support, documentation quality, and long-term availability.

### Best Practices

- Start from a documented **risk assessment** and write a **safety requirements specification** for each safety function before selecting hardware.
- Use certified components and only in the way the safety manual permits.
- Calculate PFH or PFD, safety distances, and response times with worst-case values, and keep the calculations on file.
- Use dual-channel inputs with cross-fault detection for emergency stops and interlocks, and use external device monitoring for contactors.
- Set discrepancy, filter, and watchdog times with justified values, and avoid changing them without re-validating.
- Prefer certified function blocks, and limit custom logic in the safety program.
- Keep safety and standard programs separate, and protect the safety program with access control and a signature.
- Define manual or monitored reset behavior carefully, and keep the reset outside the danger zone with full visibility.
- Never use software forcing or bypassing of safety I/O in normal operation, and control any bypass with a documented procedure.
- Validate each function after commissioning, after any modification, and after replacing a safety module, then record the results.
- Perform proof tests at the intervals required by the safety manual.
- Train personnel on the safety system, its limitations, and the procedures for maintenance and fault response.
- Manage changes through a formal process, with review of the impact on the safety functions.

**Conclusion**

Safety I/O modules extend a PLC with certified inputs and outputs that detect their own faults, monitor field wiring, and drive the machine to a safe state when a dangerous condition or failure occurs. They are one part of a complete safety function that also includes sensors, logic, and actuators, so the achieved SIL or PL depends on the architecture, diagnostic coverage, communication integrity, response time, installation practice, and validation. Safe operation relies on a documented risk assessment, correct use of certified products according to their safety manuals, careful configuration of addresses, timeouts, and discrepancy times, a controlled reset and bypass strategy, and disciplined validation, proof testing, and change management throughout the machine's life.

**Related Topics**

- Risk assessment and risk reduction methods (ISO 12100)
- ISO 13849-1 Performance Level calculation and categories
- IEC 62061 and IEC 61508 SIL verification, PFH, and PFD
- PROFIsafe, CIP Safety, and Safety over EtherCAT configuration
- Safe motion: STO, SS1, SLS, SOS, and safe position monitoring
- Light curtains, laser scanners, and muting applications
- Interlocking guards and guard locking (ISO 14119)
- Safety distance calculation (ISO 13855)
- Safety program validation and proof test procedures
- Functional safety and cybersecurity integration (IEC 62443)