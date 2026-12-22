## SIS Logic Solvers


### Overview

A **logic solver** is the part of a **Safety Instrumented System (SIS)** that reads the signals from the sensors, evaluates the trip logic, and drives the final elements. It sits between the sensor subsystem and the final element subsystem of each **Safety Instrumented Function (SIF)**. A **Safety Integrity Level (SIL)** is a discrete level (1 to 4) of required or achieved risk reduction for a safety function, and the logic solver must be suitable for the SIL of every SIF that it carries.

A logic solver can be built from different technologies:

- **Relay or hardwired logic** (electromechanical relays, solid-state logic, trip amplifiers and alarm modules)
- **Programmable electronic (PE) logic solvers**, usually called **safety PLCs**, which run an application program on certified hardware and firmware

Most modern SIS use certified safety PLCs because they offer built-in diagnostics, flexible logic, communications, and a manageable proof test. Relay and hardwired solutions remain in use for small systems, simple interlocks, and where a non-programmable solution is preferred.

**Key Points**

- The logic solver is one subsystem of the SIF, and its contribution to $PFD_{avg}$ or $PFH$ is normally small compared with the final element. Its **systematic integrity** (software, firmware, configuration, change control) is often the larger concern.
- A safety PLC is selected by certified SIL capability, architecture, diagnostic coverage, response time, availability, and the quality of its safety manual.
- The safety manual conditions of use are part of the SIL claim. Using the logic solver outside them invalidates the certificate.
- The application program, the configuration, and the access to them are lifecycle items that need verification and control throughout operation.

### Technologies

| Technology | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Electromechanical relay logic | Logic built from relay contacts and coils, usually de-energize to trip | Simple, no software, transparent behavior, immune to many cyber threats | Wiring grows quickly with complexity, wear of contacts, limited diagnostics, welded contacts need monitoring |
| Solid-state and trip amplifier logic | Non-programmable electronic modules, such as trip amplifiers, NAMUR isolators, and logic modules | Compact, fast, certified modules exist, no application program | Fixed functions, limited flexibility |
| Safety PLC (programmable electronic) | Certified processor, I/O, and firmware with an application program | Flexible, rich diagnostics, communications, easy changes (with control), large I/O counts | Software and configuration risk, security exposure, needs competent management |
| Combined or integrated BPCS and SIS platform | Safety and control functions on a common platform but with separated safety controllers and I/O | Common engineering and operator interface | Requires analysis of shared elements and independence |

IEC 61511 expects the BPCS and SIS to be separate unless the independence and common cause effects have been assessed. Where a shared platform is used, the safety controllers, I/O, and logic should still be segregated and protected against changes from the standard control side.

### Internal Architecture

#### Functional Blocks

A safety PLC typically contains:

| Block | Role |
| --- | --- |
| Input modules | Acquire analog and digital signals, with line monitoring and input diagnostics |
| Central processing unit(s) | Run the operating system and the safety application program |
| Output modules | Drive solenoids, relays, and contactors, with readback and test facilities |
| Backplane and communication modules | Connect the modules, and link to engineering stations, the BPCS, and other safety controllers |
| Power supplies | Provide redundant, supervised internal power |
| Watchdog and diagnostic circuits | Detect lockup, timing violations, and hardware faults, and force the safe state |

#### Architectures

The channel arrangement is written **MooN**: $M$ of $N$ channels must agree for the safety function to be performed. The **hardware fault tolerance (HFT)** is the number of faults that can be tolerated while the safety function is still achieved. The **diagnostic coverage (DC)** is the fraction of dangerous failures detected by on-line diagnostics.

| Architecture | HFT | Principle | Typical use |
| --- | --- | --- | --- |
| 1oo1 (single channel with diagnostics) | 0 | One channel, with internal self-tests forcing a safe state on a detected fault | Lower SIL functions, or hardware with very high diagnostic coverage |
| 1oo2 | 1 | Two channels, either one can trip | High safety, but each channel fault may cause a spurious trip |
| 2oo2 | 0 | Both channels must agree to trip | High availability, but a dangerous failure in either channel defeats the function |
| 1oo2D | 1 | Two channels with diagnostics, a channel found faulty is excluded so that the other can act alone | High safety and good availability |
| 2oo3 (triple modular redundant, TMR) | 1 | Three channels, a majority vote of two | High safety and high availability, good for continuous operation |
| 2oo2D, quad (2oo4D) | 1 or more | Two pairs of 2oo2 channels in parallel | High safety and availability in some designs |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img">
<title>Triple Modular Redundant Logic Solver (svg_diagram)</title>
<rect x="0" y="0" width="760" height="440" fill="#f7f7f7" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Triple Modular Redundant Logic Solver (svg_diagram)</text>
<text x="130" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Channel A</text>
<text x="380" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Channel B</text>
<text x="630" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Channel C</text>
<rect x="40" y="75" width="180" height="50" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="130" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Input stage A</text>
<rect x="290" y="75" width="180" height="50" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="380" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Input stage B</text>
<rect x="540" y="75" width="180" height="50" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="630" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Input stage C</text>
<rect x="40" y="155" width="180" height="60" rx="6" fill="#1f4e79" stroke="#0b2742" />
<text x="130" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Processor A</text>
<text x="130" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">program + diagnostics</text>
<rect x="290" y="155" width="180" height="60" rx="6" fill="#1f4e79" stroke="#0b2742" />
<text x="380" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Processor B</text>
<text x="380" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">program + diagnostics</text>
<rect x="540" y="155" width="180" height="60" rx="6" fill="#1f4e79" stroke="#0b2742" />
<text x="630" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Processor C</text>
<text x="630" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">program + diagnostics</text>
<rect x="40" y="245" width="180" height="50" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="130" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Output stage A</text>
<rect x="290" y="245" width="180" height="50" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="380" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Output stage B</text>
<rect x="540" y="245" width="180" height="50" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="630" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Output stage C</text>
<line x1="130" y1="125" x2="130" y2="155" stroke="#222222" stroke-width="2" />
<line x1="380" y1="125" x2="380" y2="155" stroke="#222222" stroke-width="2" />
<line x1="630" y1="125" x2="630" y2="155" stroke="#222222" stroke-width="2" />
<line x1="130" y1="215" x2="130" y2="245" stroke="#222222" stroke-width="2" />
<line x1="380" y1="215" x2="380" y2="245" stroke="#222222" stroke-width="2" />
<line x1="630" y1="215" x2="630" y2="245" stroke="#222222" stroke-width="2" />
<line x1="220" y1="185" x2="290" y2="185" stroke="#8a6d00" stroke-width="2" stroke-dasharray="5,4" />
<line x1="470" y1="185" x2="540" y2="185" stroke="#8a6d00" stroke-width="2" stroke-dasharray="5,4" />
<text x="255" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">compare</text>
<text x="505" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">compare</text>
<rect x="190" y="325" width="380" height="50" rx="8" fill="#f9e3a8" stroke="#8a6d00" />
<text x="380" y="347" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">2oo3 voter on the output signals</text>
<text x="380" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">majority wins; a disagreeing channel is flagged and isolated</text>
<line x1="130" y1="295" x2="260" y2="325" stroke="#222222" stroke-width="2" />
<line x1="380" y1="295" x2="380" y2="325" stroke="#222222" stroke-width="2" />
<line x1="630" y1="295" x2="500" y2="325" stroke="#222222" stroke-width="2" />
<line x1="380" y1="375" x2="380" y2="405" stroke="#222222" stroke-width="2" />
<polygon points="380,410 374,398 386,398" fill="#222222" />
<text x="380" y="428" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">to field final elements</text>
</svg>

The diagram shows the principle only. Manufacturers differ in where the voting happens, whether it is done in hardware or software, and how the I/O is shared between channels. The safety manual defines the real behavior.

#### Fault-Tolerant versus Fail-Safe Behavior

- A **fail-safe** logic solver forces its outputs to the safe state (usually de-energized) when it detects a fault it cannot tolerate. Availability falls, but safety is kept.
- A **fault-tolerant** logic solver keeps operating after a fault because redundant channels still agree. It gives both safety and availability, and is preferred when spurious trips are costly.

### Diagnostics

On-line diagnostics detect dangerous faults before they can cause a failure on demand. The result of a successful diagnostic is a **dangerous detected** failure, which can be reacted to, instead of a **dangerous undetected** one.

| Diagnostic | What it detects |
| --- | --- |
| Watchdog timer | Processor lockup, program overrun, loss of scheduling |
| Program flow monitoring | Execution of tasks in the wrong order or at the wrong time |
| Instruction and register tests | Faults in the arithmetic and logic unit and registers |
| Memory tests, parity, error-correcting codes, and checksums (CRC) | Corruption in RAM, ROM, flash, and the stored application program |
| Cross-comparison between channels | Differences in inputs, internal states, or outputs between redundant channels |
| Input diagnostics | Out-of-range signals (NAMUR NE43 limits), stuck values, wire breaks, shorts, and internal reference faults |
| Output diagnostics | Output readback, test pulses, short circuit and open load detection, welded contact detection |
| Voltage and temperature monitoring | Power supply faults, overheating |
| Communication diagnostics | Corrupted, delayed, repeated, or lost messages on a safety bus |

The diagnostic coverage is:

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

and the safe failure fraction is:

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{DD} + \lambda_{DU}}$$

where $\lambda_S$ is the safe failure rate, $\lambda_{DD}$ the dangerous detected failure rate, and $\lambda_{DU}$ the dangerous undetected failure rate (all per hour).

**Example**

A logic solver channel has $\lambda_S = 5.0\times10^{-7}$, $\lambda_{DD} = 4.9\times10^{-7}$, and $\lambda_{DU} = 9\times10^{-9}$ per hour (illustrative values).

$$DC = \frac{4.9\times10^{-7}}{4.9\times10^{-7} + 9\times10^{-9}} \approx 0.982, \qquad SFF = \frac{5.0\times10^{-7} + 4.9\times10^{-7}}{9.99\times10^{-7}} \approx 0.991$$

**Output**

The SFF is about 99 %. A microprocessor-based logic solver is a **Type B** subsystem under IEC 61508. Under Route 1H, a Type B subsystem with SFF at or above 99 % and HFT of 0 can support up to SIL 3, a Type B subsystem with SFF between 90 % and 99 % and HFT of 0 supports up to SIL 2, and extra HFT raises the limit. The actual claim must come from the certificate and the safety manual, which also state the systematic capability.

### Reliability and Verification

The logic solver is one series element in the SIF:

$$PFD_{SIF} \approx PFD_{sensors} + PFD_{logic} + PFD_{final}$$

Manufacturers typically give the $PFD_{avg}$ of the logic solver at stated proof test intervals, or the failure rates needed to calculate it. For a 2oo3 arrangement with common cause factor $\beta$ and proof test interval $T_I$ (hours), a simplified approximation without diagnostics or repair time is:

$$PFD_{avg,2oo3} \approx (\lambda_{DU}\,T_I)^2 + \beta\,\frac{\lambda_{DU}\,T_I}{2}$$

**Example**

For a channel with $\lambda_{DU} = 5\times10^{-8}$ per hour, $T_I = 8760$ h, and $\beta = 0.02$ (illustrative):

$$\lambda_{DU}T_I = 4.38\times10^{-4}$$



$$PFD_{avg} \approx (4.38\times10^{-4})^2 + 0.02\times\frac{4.38\times10^{-4}}{2} \approx 1.9\times10^{-7} + 4.4\times10^{-6} \approx 4.6\times10^{-6}$$

**Output**

The common cause term dominates, which is typical. The logic solver contributes a value that is small compared with the SIL 2 target of $10^{-2}$ or the SIL 3 target of $10^{-3}$, so the sensors and, above all, the final elements normally set the loop's $PFD_{avg}$.

For continuous and high-demand functions, a 1oo1 channel has $PFH \approx \lambda_{DU}$, and certificates for such use state the $PFH$ directly.

#### Availability and Spurious Trips

The **spurious trip rate** of the logic solver depends on the rate of safe failures that cause an output to go to the safe state. In a 1oo1 or 1oo2 arrangement, many internal faults cause a trip, while in 2oo3 and 1oo2D they can be tolerated. A simple availability measure is:

$$A \approx \frac{MTTF}{MTTF + MTTR}$$

where $MTTF$ is the mean time to failure of the function that causes an unavailable state and $MTTR$ is the mean time to repair. The safety manual or the vendor's availability data can be used for the logic solver contribution to the plant's spurious trip rate.

### Timing and Response Time

The logic solver adds to the SIF response time. The SIF must act within the **process safety time (PST)**, the time between a failure that starts a hazardous event and the occurrence of that event if the SIF does not act.

$$t_{SIF} = t_{sensor} + t_{logic} + t_{final}$$

For a cyclically scanned safety PLC, a conservative bound for the logic solver is:

$$t_{logic} \approx t_{in} + 2\,t_{scan} + t_{out}$$

where $t_{in}$ is the input module conversion and filter time, $t_{scan}$ is the cycle time of the safety task, and $t_{out}$ is the output module update time. The factor of two reflects that a signal change can occur just after it was sampled and then needs one more cycle to be processed and written out. [Inference] Some platforms specify the worst-case response time with different formulas, for example when there are communication links or multiple tasks, so use the vendor's method.

**Example**

| Element | Time (illustrative) |
| --- | --- |
| Transmitter response and damping | 300 ms |
| Input module conversion and filter ($t_{in}$) | 20 ms |
| Safety task scan time ($t_{scan}$) | 25 ms |
| Output module update ($t_{out}$) | 5 ms |
| Solenoid and valve closure | 3000 ms |

$$t_{logic} \approx 20 + 2\times25 + 5 = 75\ \text{ms}$$



$$t_{SIF} \approx 300 + 75 + 3000 = 3375\ \text{ms}$$

**Output**

The logic solver contributes about 2 % of the total, so the valve stroke time dominates. If the PST were 5 s, a response of 3.4 s would leave a margin of about 1.6 s. Many companies require a larger margin, such as a response of no more than half the PST. That is a company rule and not a requirement of the standards.

#### Fault Reaction Time

A second timing requirement relates to faults inside the logic solver. A dangerous fault must be detected and the safe reaction started before the fault could cause a failure on demand. The sum of the diagnostic test interval and the reaction time must therefore be shorter than the PST, with margin:

$$t_{diag} + t_{react} \le PST$$

The watchdog time and the safety time settings in the logic solver are chosen with this in mind, and each setting should be recorded in the SRS or in the configuration document.

```mermaid
flowchart TD
    A["Start of safety task cycle"] --> B["Read inputs and validate: range, line monitoring, stuck checks"]
    B --> C["Cross-compare redundant channels or run internal self-tests"]
    C --> D{"Fault detected?"}
    D -- "Yes, tolerable" --> E["Flag fault, apply degradation rule, raise diagnostic alarm"]
    D -- "Yes, not tolerable" --> F["Drive outputs to safe state and hold; require repair"]
    D -- "No" --> G["Execute safety application program"]
    E --> G
    G --> H["Vote and latch trip logic, apply bypass and reset rules"]
    H --> I["Write outputs with readback and pulse tests"]
    I --> J["Retrigger watchdog and update communication data"]
    J --> A
    K["Watchdog expires"] --> F
```

### Input and Output Design

#### Analog Inputs

- Use **transmitters** with a 4-20 mA signal, often with a digital HART signal for diagnostics. The logic solver treats signals outside the NAMUR NE43 valid range (approximately 3.8 to 20.5 mA) as a fault.
- Connect each channel of a redundant measurement to a **different input module**, and where possible to a different cable and junction box, to avoid a single module or wiring fault affecting several channels.
- Apply **input filtering** carefully. It reduces noise but adds delay and counts towards the response time.
- Compare the redundant channels in the program, and raise a **discrepancy alarm** when the difference exceeds a limit.

#### Digital Inputs

- Use **end-of-line resistors** or equivalent line monitoring for switch inputs, so that wire breaks and short circuits are detected.
- Use **normally closed** (de-energize to trip) contacts so that a wire break or a loss of power gives the safe state.
- Check **discrepancy time** for dual-channel inputs such as two-channel emergency stops, to detect a stuck or welded contact.

#### Digital Outputs

- The standard arrangement is **de-energize to trip**: the output is energized in normal operation and de-energizes on a trip or on a fault.
- Outputs have **readback** and **pulse testing**, which briefly switch the output off to verify that the switch can open, without disturbing the final element (the pulse is shorter than the solenoid's response).
- For higher availability, solenoids can be driven through a **two-out-of-two** series arrangement for safety, with **parallel** pairs for availability (a quad arrangement).
- For **energize to trip** functions, such as some fire protection actuators, the output circuit needs **line monitoring** for open and short circuits, because the loss of power does not give the safe action.

#### Field Power and Grounding

- Use **redundant, supervised power supplies**, with separate fuses or breakers for the channels and for the field loop power.
- Plan for a loss of a single supply, and for the power-up sequence, so that the outputs remain in the safe state until the logic has started and validated its inputs.
- Provide **ground fault detection** where the safety manual requires it.

### Certification and the Safety Manual

A certified logic solver comes with:

| Item | Content |
| --- | --- |
| IEC 61508 certificate | The SIL capability (for example, "suitable for SIL 3 applications"), the systematic capability (SC), the certified hardware and firmware versions, and the assessor |
| Safety manual | The operating conditions, installation limits, safety parameters, the failure rates ($\lambda_S$, $\lambda_{DD}$, $\lambda_{DU}$), the diagnostic coverage and test intervals, the proof test procedure, and the rules for application programming |
| FMEDA report | The failure modes, effects, and diagnostic analysis that produce the failure rates and SFF |
| Certified function block library | The pre-tested safety function blocks that the application program may use |
| Release notes | The firmware and software versions that the certification covers, and known limitations |

The safety manual conditions are part of the SIL claim. Typical conditions are:

- the allowed **firmware and software versions**
- the **ambient temperature and environmental limits**
- the **mission time** and proof test interval of the logic solver
- the **maximum number of I/O**, the allowed module combinations, and slot positions
- the **safety parameters** and settings (watchdog times, discrepancy times, test pulse configuration)
- the **programming rules**, such as the allowed languages and function blocks, and limits on program size and cycle time
- the **handling of forced values** and online changes, which may be restricted in safety mode

### Selection Criteria

| Criterion | What to check |
| --- | --- |
| SIL capability | Certified for the highest SIL needed, including systematic capability and the architecture |
| Architecture and availability | 1oo2D, 2oo3, or other structure that matches the spurious trip and availability target |
| Diagnostic coverage and SFF | Values in the safety manual and the effect on the architectural constraints |
| Response time | Worst-case logic solver response at the planned scan time and I/O configuration |
| I/O capacity and types | Analog and digital counts, HART support, line monitoring, output current and isolation, hazardous area options |
| Integration with BPCS | Interface type, read-only protection from the BPCS, time synchronization, alarm and event handling |
| Communication options | Safety bus (such as PROFIsafe, CIP Safety, FSoE) and standard protocols, with the safety layer as a "black channel" |
| Programming environment | Supported IEC 61131-3 languages, certified libraries, simulation, version control, online change policy |
| Environment | Temperature, humidity, vibration, and corrosion class (such as ISA-71.04 G3 for corrosive atmospheres), EMC compliance |
| Cybersecurity | Hardware key switch, access control, secure firmware update, logging, conformance with the IEC 62443 series |
| Lifecycle support | Product support period, spare parts, firmware update policy, and training |
| Operating experience | Proven in use data and the user's own experience, relevant to prior-use arguments |

### Application Program

The application program defines the actual safety logic. It is classified under IEC 61511 as written in a **limited variability language (LVL)** when it is made of pre-defined, certified function blocks with parameters, and as **full variability language (FVL)** when general programming constructs are used. Most SIS programs are LVL, which keeps the verification effort manageable.

Good practice for the application program:

- **Specify before coding**: a software specification traced to the SRS, with each SIF identified.
- **Use certified function blocks** (for example, PLCopen Safety blocks such as SF_EmergencyStop or the vendor's equivalents) in preference to custom code.
- **Keep it simple**: avoid complex arithmetic, deep nesting, and dynamic behavior. Use consistent naming and structure.
- **Separate safety and non-safety code**: the safety task must not depend on non-safety data in a way that could defeat it. Data from non-safety sources enter as inputs that are validated, or as non-critical information.
- **Review and test** against the SRS with simulation, followed by FAT and site tests.
- **Protect and sign** the program: record the program signature or checksum at validation, and check it at each commissioning and after any change.

**Example**

A vendor-neutral Structured Text block that combines a voted trip with a bypass that expires. It is illustrative. A real implementation in a certified safety PLC should use the vendor's certified blocks and the plant's bypass procedure.

```iecst
FUNCTION_BLOCK FB_TripBypass
VAR_INPUT
    TripCond     : BOOL;          (* TRUE = voted trip condition present *)
    BypassKey    : BOOL;          (* hardwired key switch, TRUE = bypass requested *)
    BypassPermit : BOOL;          (* TRUE = authorization permit given *)
    MaxBypass    : TIME := T#4h;  (* maximum bypass duration *)
    ResetCmd     : BOOL;          (* operator reset pushbutton *)
END_VAR
VAR_OUTPUT
    OutputEnable  : BOOL;         (* TRUE = energized; FALSE = trip (de-energize to trip) *)
    BypassActive  : BOOL;
    BypassExpired : BOOL;
END_VAR
VAR
    BypassTmr : TON;
    TripLatch : BOOL := TRUE;     (* power-up in tripped state, reset required *)
    ResetPrev : BOOL;
    BypassReq : BOOL;
END_VAR

BypassReq := BypassKey AND BypassPermit;
BypassTmr(IN := BypassReq, PT := MaxBypass);
BypassExpired := BypassTmr.Q;
BypassActive  := BypassReq AND NOT BypassTmr.Q;

(* A trip is latched whenever the condition is present and no valid bypass is active *)
IF TripCond AND NOT BypassActive THEN
    TripLatch := TRUE;
END_IF;

(* Reset on a rising edge, only when the trip condition has cleared *)
IF TripLatch AND ResetCmd AND NOT ResetPrev AND NOT TripCond THEN
    TripLatch := FALSE;
END_IF;
ResetPrev := ResetCmd;

OutputEnable := NOT TripLatch;
END_FUNCTION_BLOCK
```

**Output**

| Condition | BypassActive | OutputEnable |
| --- | --- | --- |
| Normal, no trip condition, no bypass | FALSE | TRUE |
| Trip condition present, no bypass | FALSE | FALSE (latched) |
| Trip condition present, valid bypass active | TRUE | TRUE (bypassed, alarm required) |
| Bypass still requested after 4 h, trip condition present | FALSE (expired) | FALSE (latched) |
| Trip condition cleared, reset on rising edge | FALSE | TRUE |

A bypass that expires while the trip condition is present trips the process immediately, so the procedure must tell operators to restore the protection before the limit. Power-up and warm start behavior depends on the platform's retention rules and must be checked against the safety manual. The bypass alarm, the logging, and the key switch wiring (hardwired into a safety input) are part of the design.

### Communications and Interfaces

#### SIS to BPCS Interface

The BPCS needs data from the SIS (status, trip first-out, diagnostics, bypass state), but must not be able to defeat the SIS. Common rules:

- **Read-only** communication from the SIS to the BPCS (for example, a Modbus or Ethernet link on which the BPCS cannot write to safety variables), or a controlled and verified write channel for a few non-safety values.
- Where a BPCS signal is needed in the safety logic, treat it as an **untrusted input** with validation, and do not use it to override a trip.
- Use **hardwired signals** for critical functions such as manual emergency shutdown and for the trip signal that the BPCS needs to coordinate.
- Provide **sequence of events (SOE)** recording with time synchronization in the SIS, to support incident analysis.

#### Safety Communication

Safety PLCs exchange safety data using safety protocols, based on the **black channel** principle, where the standard communication path is assumed to be unreliable and the safety layer detects its errors. A safety layer typically includes:

- sequence numbers, to detect lost, repeated, or reordered messages
- time stamps and timeouts, to detect delays
- CRCs and unique addresses, to detect corruption and misrouting
- watchdog connections, which put the receiving device in the safe state if messages stop

The safety protocols specified in IEC 61784-3, such as PROFIsafe, CIP Safety, and FSoE, are common examples. The configuration, such as the monitoring time, forms part of the response time calculation.

### Cybersecurity

Because a modern logic solver is a networked, programmable device, its security affects the integrity of the SIF. IEC 61511 calls for a security risk assessment of the SIS, and the IEC 62443 series is commonly used for the detail. Typical measures:

- put the safety controllers in a **separate network zone**, with firewalls and controlled conduits to the BPCS and the business network
- use the **mode key switch** (RUN, PROGRAM, REMOTE) so that the program cannot be changed in the run position
- restrict and log access to the **engineering workstation**, use individual accounts, and control removable media
- apply **secure update procedures** for firmware and program downloads, with a verified source and change approval
- disable unused services and ports, and monitor for unexpected connections
- keep **backups** of the validated program and configuration, stored with their checksums

### Operation and Maintenance

#### Modes and Online Changes

- In the **run mode** with the key switch locked, the logic cannot be modified.
- **Online changes** are restricted or disallowed in some safety PLCs while in safety mode. Where allowed, they need a management of change procedure and re-verification, because an online change could introduce a fault into an active safety function.
- **Forcing** of inputs and outputs overrides the real signal. A forced value must be authorized, limited in time, alarmed, and removed after the work. Some logic solvers inhibit forcing of safety I/O, and the plant procedure must follow the platform's rules.

#### Proof Testing of the Logic Solver

A proof test reveals dangerous undetected faults that the diagnostics cannot find. The safety manual states the interval and the procedure for the logic solver, which is often long (for example, ten years or more, or at each shutdown) because of the high diagnostic coverage. The loop proof test, which includes the logic solver as a part of the whole function, is carried out at the interval assumed for the SIF. It should confirm:

- correct response of each input, with the trip occurring at the right setpoint
- correct trip, reset, and bypass logic
- correct operation of each output, including outputs that normally stay energized
- the response time of the SIF
- the diagnostic alarms and the status indications

For a test that does not cover all failures, with proof test coverage $PTC$ and a mission time $T_{LT}$ before a complete test or replacement:

$$PFD_{avg,1oo1} \approx \lambda_{DU}\left[PTC\,\frac{T_I}{2} + (1-PTC)\,\frac{T_{LT}}{2}\right]$$

#### Fault Handling

- Respond to **diagnostic alarms** within the repair time assumed in the calculation. A faulty module in a redundant system is replaced online (hot swap) where the platform allows it, and the redundancy is verified after the repair.
- Record every fault, trip, demand, and repair, and compare them with the assumed demand and failure rates.
- Use **spare parts** of the certified revision. A replacement module with a different hardware or firmware version may not be covered by the certificate.

#### Management of Change

Any change to the program, the configuration, the firmware, the hardware, or the network connections that affects the logic solver follows the management of change procedure. The steps are impact analysis, update of the specification, modification under version control, verification and testing (including regression tests of unchanged functions), approval, and update of the documentation and the program signature.

### Documentation Set

| Document | Content |
| --- | --- |
| Logic solver selection record | The reasons for the choice and the checks against the SRS |
| Safety manual conformance checklist | How each condition of use is met, with evidence |
| I/O list and cause and effect matrix | Mapping of field signals to logic and outputs |
| Software specification and program documentation | Functions, structure, and traceability to the SRS |
| Configuration record | Hardware layout, firmware versions, safety parameters, network settings, passwords policy |
| Verification, FAT, SAT, and validation reports | Test cases, results, deviations, and approvals |
| Proof test procedures and records | Test steps, intervals, and results |
| Change, bypass, and force logs | Authorization, durations, and restoration |
| Program signature records | Checksums at validation and after each approved change |

### Common Pitfalls

- Treating the SIL certificate as proof of the SIL of the loop, and neglecting the sensors and the valves
- Using the logic solver outside the conditions in the safety manual, such as an unlisted firmware or module combination
- Connecting redundant sensors to the same input module, or putting redundant solenoids on the same output module and fuse
- Allowing the BPCS to write to safety variables, or sharing a network and workstation without a security assessment
- Ignoring scan time and filter settings, so that the response time exceeds the process safety time
- Leaving the mode key switch in program position, or leaving forces and bypasses in place without a time limit
- Making online changes without impact analysis and re-test
- Overlooking the power-up and restart behavior, which may re-energize outputs before the logic has validated its inputs
- Not recording the program signature, so that unauthorized or unverified changes cannot be detected
- Replacing modules with a different revision than the certified one

**Key Points**

- The logic solver evaluates the trip logic and drives the final elements, and may be relay-based, solid-state, or a certified safety PLC.
- Architecture (1oo2D, 2oo3), diagnostic coverage, and systematic capability determine the SIL claim and the availability, and the safety manual defines the conditions of use.
- Response time and fault reaction time must fit within the process safety time.
- The application program, configuration, bypass, forcing, and change control are as important as the hardware for keeping the SIL.
- Security and independence from the BPCS are part of the logic solver design.

**Conclusion**

A SIS logic solver is not just a certified box. Its integrity depends on choosing a suitable architecture, respecting the safety manual, designing the I/O and power for independence, writing and verifying the application program against the SRS, and keeping the whole under strict change, bypass, and security control during operation.

**Next Steps**

**Related Topics**

- Safety PLC programming with PLCopen Safety function blocks
- SIL verification: architectural constraints, common cause, and proof test coverage
- Safety communication protocols and the black channel principle
- Safety Requirements Specification content and templates
- Bypass, override, and force management for SIS
- SIS and BPCS independence and interface design
- Factory acceptance testing and validation of safety logic
- Cybersecurity of safety instrumented systems under IEC 62443
- Final element design: valves, solenoids, and partial stroke testing
- Management of change for safety application programs