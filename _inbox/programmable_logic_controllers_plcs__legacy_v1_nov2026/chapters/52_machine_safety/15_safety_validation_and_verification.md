## Safety Validation and Verification


### Introduction and Purpose

A safety function is only as good as the evidence that it works. Designing a safety circuit, programming a safety PLC, or selecting a certified drive does not by itself show that the machine is safe. Verification and validation (V&V) provide that evidence in a structured, documented, and repeatable way.

- **Verification** answers the question: *Was the safety function designed and built correctly?* It checks each design step against its specification, using reviews, calculations, and analysis.
- **Validation** answers the question: *Does the implemented safety function actually achieve the required risk reduction?* It checks the finished machine against the safety requirements, using analysis and testing, including fault injection.

For PLC-based machinery, V&V covers hardware (sensors, safety relays, safety PLCs, drives, contactors, wiring), software (safety logic and configuration), and the interaction with the machine (stopping time, distances, modes, reset behavior).

V&V is also the point where hidden assumptions get exposed. Typical findings include wrong wiring, parameters left at defaults, unmonitored contactor feedback, an overly optimistic stopping time, and logic that does not match the intended sequence.

### Foundational Terms

| Term | Concise Definition |
| --- | --- |
| Safety function | A control function whose failure can increase risk, such as stopping hazardous motion when a guard opens. |
| SRP/CS | Safety-Related Part of a Control System, the hardware and software that performs a safety function (ISO 13849-1 term). |
| SRECS / SRCF | Safety-Related Electrical Control System and Safety-Related Control Function (IEC 62061 terms). |
| SRS | Safety Requirements Specification, which defines each safety function, its required integrity, response time, and fault reaction. |
| PL | Performance Level (a to e) per ISO 13849-1. |
| SIL | Safety Integrity Level (1 to 3 for machinery) per IEC 62061 and IEC 61508. |
| PFH | Probability of dangerous Failure per Hour. |
| MTTFd | Mean Time To dangerous Failure of a channel. |
| B10d | Number of cycles after which 10 percent of components fail dangerously. |
| DC / DCavg | Diagnostic Coverage of a component and the average over a channel. |
| CCF | Common Cause Failure. |
| HFT / SFF | Hardware Fault Tolerance and Safe Failure Fraction (IEC 61508 and IEC 62061 architectural constraints). |
| Mission time | The period for which the safety data is valid, commonly 20 years. |
| Proof test | A periodic test that reveals dangerous undetected failures. |
| Fault exclusion | A justified decision to assume that a fault cannot occur, so it does not need to be analyzed or tested. |
| Fault injection | Deliberately applying a fault (wire break, short, stuck contact) to verify that the system reaches or stays in a safe state. |
| FAT / SAT | Factory Acceptance Test and Site Acceptance Test. |
| Safety signature / checksum | A value calculated from the safety program and configuration, used to prove that the validated version is the one running. |
| Passivation | Safe substitution of input values, or de-energizing of outputs, when a safety I/O fault is detected. |
| FSA | Functional Safety Assessment, an independent review of the safety lifecycle evidence. |

### Standards Landscape

Always verify the edition and regional adoption for the project at hand.

| Standard | Relevance to V&V |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction. The final step confirms that the risk has been adequately reduced. |
| ISO 13849-1 | Design of safety-related parts of control systems (PL, Category, MTTFd, DC, CCF, software). Defines verification of the achieved PL against the required PL. |
| ISO 13849-2 | Validation of safety-related parts of control systems. Defines validation by analysis and testing, fault lists, fault exclusions, and technology-specific annexes (mechanical, pneumatic, hydraulic, electrical). |
| IEC 62061 | Functional safety of machinery control systems (SIL). Includes a design and development process with verification and validation requirements. |
| IEC 61508 (parts 1 to 7) | Generic functional safety standard. Source of lifecycle, software, and independence concepts used for certified components. |
| ISO/TR 23849 | Guidance on using ISO 13849-1 and IEC 62061 together. |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines, including tests such as continuity of the protective bonding circuit, insulation, and function tests. |
| ISO 13855 | Positioning of safeguards, which uses the measured total stopping time. |
| ISO 14119 | Interlocking devices, including checks for defeat resistance. |
| ISO 13850 | Emergency stop, including its function test requirements. |
| IEC 61496 series | ESPE (light curtains, scanners, vision-based devices), including test and installation checks. |
| IEC 61800-5-2 | Safety functions of drive systems, such as STO and SS1. |
| IEC 61131-6 | Functional safety for PLCs. [Unverified] Confirm the current status and applicability to the platform in use. |
| IEC 61000-6-7 | Generic immunity requirements for equipment intended to perform safety functions. [Unverified] Confirm edition and applicability. |
| ISO 10218-1/-2 | Robots and robot applications, with specific verification and validation requirements for robot cells. |
| IEC 62443 | Industrial cybersecurity, relevant to protecting validated safety configurations. |
| ANSI B11.0 and B11.26, NFPA 79, OSHA 29 CFR 1910.212 | North American machine safeguarding and control reliability requirements. |
| EU Machinery Directive 2006/42/EC and Machinery Regulation (EU) 2023/1230 | Regulatory frameworks that require evidence of conformity. [Unverified] Confirm the application dates and the harmonized standard lists in force. |

### Verification and Validation Compared

| Aspect | Verification | Validation |
| --- | --- | --- |
| Question | Did we build the safety function right? | Did we build the right safety function, and does it work on the machine? |
| Reference | The design specification of each lifecycle phase | The safety requirements specification and the risk assessment |
| Methods | Reviews, calculations (PL, PFH, MTTFd), static analysis, inspections, module tests | Functional tests, fault injection, response time and stopping measurements, environmental checks |
| Timing | During and after each design phase | After integration, at FAT and SAT, and after changes |
| Typical output | Calculation sheets, review records, verification reports | Validation plan, test records, validation report |
| Independence | Recommended | Required to a degree appropriate to the risk, and generally performed by someone other than the designer |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" width="900" height="460" role="img" aria-label="Safety V-Model for Verification and Validation (svg_diagram)">
<title>Safety V-Model for Verification and Validation (svg_diagram)</title>
<rect width="900" height="460" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Safety V-Model for Verification and Validation (svg_diagram)</text>
<rect x="30" y="60" width="250" height="50" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="155" y="81" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">Safety requirements</text>
<text x="155" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">specification (SRS)</text>
<rect x="90" y="140" width="250" height="50" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="215" y="161" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">Architecture design:</text>
<text x="215" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">category, PL or SIL target</text>
<rect x="150" y="220" width="250" height="50" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="275" y="241" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">Detailed design:</text>
<text x="275" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">hardware, wiring, software</text>
<rect x="325" y="300" width="250" height="50" fill="#fff8e1" stroke="#ef6c00" stroke-width="2" />
<text x="450" y="321" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#e65100">Implementation:</text>
<text x="450" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#e65100">build, wire, program</text>
<rect x="500" y="220" width="250" height="50" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="625" y="241" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1b5e20">Unit and module</text>
<text x="625" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1b5e20">verification</text>
<rect x="560" y="140" width="250" height="50" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="685" y="161" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1b5e20">Integration verification:</text>
<text x="685" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1b5e20">PL or SIL calculation, FAT</text>
<rect x="620" y="60" width="250" height="50" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="745" y="81" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1b5e20">Validation: SAT, fault injection,</text>
<text x="745" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1b5e20">functional tests vs SRS</text>
<line x1="155" y1="110" x2="215" y2="140" stroke="#37474f" stroke-width="2" marker-end="url(#arrVv)" />
<line x1="215" y1="190" x2="275" y2="220" stroke="#37474f" stroke-width="2" marker-end="url(#arrVv)" />
<line x1="275" y1="270" x2="400" y2="300" stroke="#37474f" stroke-width="2" marker-end="url(#arrVv)" />
<line x1="575" y1="325" x2="625" y2="270" stroke="#37474f" stroke-width="2" marker-end="url(#arrVv)" />
<line x1="625" y1="220" x2="685" y2="190" stroke="#37474f" stroke-width="2" marker-end="url(#arrVv)" />
<line x1="685" y1="140" x2="745" y2="110" stroke="#37474f" stroke-width="2" marker-end="url(#arrVv)" />
<line x1="280" y1="85" x2="620" y2="85" stroke="#c62828" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrVv)" />
<text x="450" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c62828">validated against</text>
<line x1="340" y1="165" x2="560" y2="165" stroke="#c62828" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrVv)" />
<text x="450" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c62828">verified against</text>
<line x1="400" y1="245" x2="500" y2="245" stroke="#c62828" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrVv)" />
<text x="450" y="237" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c62828">checked against</text>
<text x="450" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Left side: specification and design. Right side: verification and validation of each level.</text>
<text x="450" y="415" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Change at any level returns to the matching level for re-verification and revalidation.</text>
<text x="450" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Phase names vary between standards. The V-shape expresses the pairing of design and check.</text>
</svg>

### Lifecycle Context and Planning

#### Safety Plan and Validation Plan

V&V is planned before the design is complete. A **validation plan** commonly contains:

- Identification of each safety function and its requirements from the SRS.
- Required PL or SIL, response time, fault reaction, and operating modes in which the function applies.
- The validation method for each requirement (analysis, test, or both) and the acceptance criteria.
- The fault list and the fault exclusions with their justification.
- Test equipment, test conditions, and the software and firmware versions under test.
- Roles, independence, and responsibilities for each activity.
- Procedure for recording and resolving non-conformances.

#### Independence and Competence

Validation should be performed by persons competent in the technology who are independent of the design to a degree matching the risk. The higher the required integrity, the more independence matters. [Inference] For high-integrity functions (PL e or SIL 3), many organizations require a different person or team and a documented functional safety assessment, but the exact level of independence is determined by the applicable standard and company procedures.

#### Process Overview

```mermaid
flowchart TD
    A["Risk assessment and safety requirements specification"] --> B["Design and verification: calculations, reviews, static checks"]
    B --> C["Validation plan: methods, fault lists, acceptance criteria"]
    C --> D["Implementation: wiring, programming, configuration"]
    D --> E["Verification of implementation: inspections, module and software tests"]
    E --> F["FAT: functional tests and fault injection"]
    F --> G["Installation and SAT: tests on the machine"]
    G --> H{"All requirements met?"}
    H -- "No" --> I["Record non-conformance, correct, repeat affected steps"]
    I --> E
    H -- "Yes" --> J["Validation report, signatures recorded, release for operation"]
    J --> K["Operation: proof tests, change management, periodic review"]
```

### Verification Activities

#### Specification Review

Verification starts with the SRS. Every safety function should be reviewed for:

- A clear trigger (what demands the function), a clear safe state, and the reaction time limit.
- Required PL or SIL, with the risk graph or risk assessment basis.
- Behavior in every operating mode (automatic, manual, maintenance).
- Fault reactions, such as stop category and reset requirements.
- Interfaces to other functions (muting, bypass, restart, brake control).
- Environmental conditions and expected lifetime.

Ambiguity at this stage is the most expensive kind. A function that is wrongly specified can pass every later check and still be unsafe.

#### Architecture and Quantitative Verification (ISO 13849-1 Route)

For each safety function the achieved PL is verified against the required PL. The following parameters enter the evaluation.

**Categories**

| Category | Structural Idea | Typical Maximum PL |
| --- | --- | --- |
| B | Basic principles, single channel, no diagnostics | b |
| 1 | Well-tried components and principles, single channel | c |
| 2 | Single channel with periodic test by a test channel | d |
| 3 | Redundant two-channel structure with diagnostics so a single fault does not lose the function | e |
| 4 | As Category 3, with high diagnostics so accumulation of faults is also covered | e |

**MTTFd and DC classes**

| Class | MTTFd of a channel | DC |
| --- | --- | --- |
| None |  | less than 60 percent |
| Low | 3 years to less than 10 years | 60 percent to less than 90 percent |
| Medium | 10 years to less than 30 years | 90 percent to less than 99 percent |
| High | 30 years to 100 years (capped at 100 years) | 99 percent or more |

**Common cause failure score.** A two-channel architecture needs at least 65 points out of 100 from the CCF measures: separation (15), diversity (20), design, application and experience (20), assessment and analysis (5), competence and training (5), and environmental influences (35). [Unverified] Confirm the exact point values and measures in the edition of ISO 13849-1 used.

**Component MTTFd from B10d.** For components that wear by switching (contactors, relays, valves), the operating frequency is

$$n_{op} = \frac{d_{op} \cdot h_{op} \cdot 3600}{t_{cycle}}$$

where $d_{op}$ is the number of operating days per year, $h_{op}$ the number of hours per day, and $t_{cycle}$ the time between cycles in seconds. Then

$$MTTF_d = \frac{B_{10d}}{0.1 \cdot n_{op}}$$

and the number of years until 10 percent of a component population has failed dangerously is

$$T_{10d} = \frac{B_{10d}}{n_{op}}$$

The mission time normally assumed is 20 years, so a component with $T_{10d}$ shorter than the mission time must be replaced at the corresponding interval.

**Channel MTTFd from several components.**

$$\frac{1}{MTTF_d} = \sum_{i}\frac{1}{MTTF_{d,i}}$$

**Symmetrization of two channels with different MTTFd.**

$$MTTF_d = \frac{2}{3}\left(MTTF_{d,C1} + MTTF_{d,C2} - \frac{1}{\frac{1}{MTTF_{d,C1}} + \frac{1}{MTTF_{d,C2}}}\right)$$

**Average diagnostic coverage.**

$$DC_{avg} = \frac{\sum_i \frac{DC_i}{MTTF_{d,i}}}{\sum_i \frac{1}{MTTF_{d,i}}}$$

**Combining serial blocks.** The PL of a safety function made of serial subsystems is limited by the lowest PL, reduced when many blocks share that lowest value. With $N_{low}$ as the number of blocks at the lowest PL, ISO 13849-1 gives a table, commonly summarized as follows. [Unverified] Confirm in the edition applied.

| Lowest PL of any block | $N_{low}$ | Resulting PL |
| --- | --- | --- |
| a | more than 3 | none (not allowed) |
| a | 3 or fewer | a |
| b | more than 2 | a |
| b | 2 or fewer | b |
| c | more than 2 | b |
| c | 2 or fewer | c |
| d | more than 3 | c |
| d | 3 or fewer | d |
| e | more than 3 | d |
| e | 3 or fewer | e |

**Example**

A guard interlock function uses a dual-channel door switch and two output contactors (K1, K2) with mirror contacts monitored by a safety controller. Each channel contains one switch contact (S1 or S2) and one contactor (K1 or K2). The values below are illustrative and are not taken from any product.

- Door switch contact: $B_{10d} = 2.0\times10^{6}$ cycles, door opened 3 times per hour, so $t_{cycle} = 1200\ \text{s}$.
- Contactor: $B_{10d} = 1.3\times10^{6}$ cycles, switched once per minute, so $t_{cycle} = 60\ \text{s}$.
- Operation: $d_{op} = 220$ days, $h_{op} = 16$ hours.

$$n_{op,S} = \frac{220 \cdot 16 \cdot 3600}{1200} = 10\,560\ \text{per year}$$



$$MTTF_{d,S} = \frac{2.0\times10^{6}}{0.1\cdot10\,560} = 1893.9\ \text{years}$$



$$n_{op,K} = \frac{220 \cdot 16 \cdot 3600}{60} = 211\,200\ \text{per year}$$



$$MTTF_{d,K} = \frac{1.3\times10^{6}}{0.1\cdot211\,200} = 61.55\ \text{years}$$

Channel MTTFd:

$$\frac{1}{MTTF_{d,ch}} = \frac{1}{1893.9} + \frac{1}{61.55} = 0.000528 + 0.016247 = 0.016775\ \text{per year}$$



$$MTTF_{d,ch} = 59.6\ \text{years}$$

Both channels are identical, so no symmetrization is needed. Assume $DC_S = 60\%$ (cross-monitoring by the safety controller) and $DC_K = 99\%$ (mirror contact monitoring):

$$DC_{avg} = \frac{0.60\cdot0.000528 + 0.99\cdot0.016247}{0.016775} = \frac{0.016401}{0.016775} = 0.978$$

Replacement interval for the contactor:

$$T_{10d,K} = \frac{1.3\times10^{6}}{211\,200} = 6.16\ \text{years}$$

**Output**

| Parameter | Result | Class |
| --- | --- | --- |
| Channel MTTFd | 59.6 years | High |
| DCavg | 97.8 percent | Medium |
| Contactor replacement interval | about 6 years | Shorter than the 20-year mission time, so scheduled replacement is required |
| Door switch $T_{10d}$ | $2.0\times10^{6}/10\,560 = 189$ years | Longer than mission time |

A Category 3 structure with high MTTFd and medium DCavg supports PL e, provided the CCF score is at least 65 and the other subsystems (safety controller, door switch device data) also reach PL e. The safety function is then compared with the required PL from the risk assessment. The achieved PL is only valid while the contactors are replaced on schedule and the feedback monitoring is actually wired and evaluated.

#### Quantitative Verification (IEC 62061 Route)

The IEC 62061 route works with subsystems, each with a SIL claim limit and a PFH. For subsystems in series,

$$PFH_{total} = \sum_{i} PFH_i$$

The achieved SIL must satisfy both the PFH band and the architectural constraints (HFT and SFF, or the equivalent route for the subsystem). A conversion from B10d to a dangerous failure rate for a switching component is

$$\lambda_D = \frac{0.1 \cdot C}{B_{10d}}$$

where $C$ is the number of cycles per hour.

**Example**

For the contactor above, $C = 3600/60 = 60$ cycles per hour:

$$\lambda_D = \frac{0.1\cdot60}{1.3\times10^{6}} = 4.62\times10^{-6}\ \text{per hour}$$

**Output**

A single contactor has a dangerous failure rate of about $4.6\times10^{-6}$ per hour. In a single-channel arrangement that would not support a high safety integrity, which is why redundancy, diagnostics, and the subsystem PFH from the formulas of the standard are used to establish the claimed SIL. Verify the subsystem formulas against the edition of IEC 62061 applied, or use a recognized calculation tool.

PFH bands for PL and SIL:

| PL | PFH range (1/h) | Approximate SIL |
| --- | --- | --- |
| a | $10^{-5} \le PFH < 10^{-4}$ | none |
| b | $3\times10^{-6} \le PFH < 10^{-5}$ | none |
| c | $10^{-6} \le PFH < 3\times10^{-6}$ | SIL 1 |
| d | $10^{-7} \le PFH < 10^{-6}$ | SIL 2 |
| e | $10^{-8} \le PFH < 10^{-7}$ | SIL 3 |

The correspondence is approximate. The standards define the exact conditions for claiming either.

#### Hardware and Wiring Verification

| Check | What to Verify |
| --- | --- |
| Component identification | Part numbers, certificates, firmware or hardware revision, and safety data match the design. |
| Rated use | Voltage, current, switching category, ambient conditions, and mounting fit the application and the data used in the calculation. |
| Wiring to drawings | Every safety circuit is traced, point to point, against the schematic. |
| Channel separation | Redundant channels are separated or protected, so a single fault cannot affect both (or an accepted fault exclusion is documented). |
| Cross-fault protection | Short circuits between channels are detected (test pulses, different potentials) or excluded under the standard's conditions. |
| Power supply | PELV supply, protection against overvoltage, and no shared supply that can defeat both channels. |
| Feedback and monitoring | Mirror contacts, EDM inputs, and STO feedback are wired and evaluated. |
| Mechanical mounting | Guard switches, actuators, and sensors are fixed with tamper-resistant fastening, correct gap, and alignment. |
| Defeat resistance | Coded actuators, concealed mounting, or other measures per ISO 14119 are in place. |
| Marking | Safety devices, circuits, and safety conductors are identified. |
| Protective bonding and insulation | Tests required by IEC 60204-1 are done and recorded. |

#### Software Verification

For safety program verification, the structure and the code are examined against the design, in addition to testing them.

| Activity | Purpose |
| --- | --- |
| Software safety requirements review | Each requirement is complete, unambiguous, testable, and traced to the SRS. |
| Design review | Module structure, interfaces, data flow, and fault reactions are clear and simple. |
| Code review | Logic matches the design, with no unreachable code, uninitialized variables, or hidden dependencies. |
| Use of certified blocks | Prefer certified safety function blocks over custom logic for standard functions. |
| Static analysis / consistency checks | Compilers and checkers for the platform detect type, range, and interface faults. |
| Module tests | Each function block is tested in isolation against its specification. |
| Integration tests | Interactions between blocks, I/O, and communication are tested. |
| Complexity limits | Keep modules small, with limited variability language where possible. |
| Version and configuration control | The exact program, parameters, and firmware are identified and under change control. |

ISO 13849-1 distinguishes **limited variability language** (such as ladder logic or function block diagrams restricted to a limited set of certified blocks) from **full variability language** (general programming languages). Limited variability language allows simpler, less burdensome software requirements, while full variability language increases the software safety requirements considerably. [Unverified] Confirm the exact requirements for each in the standard's software clauses.

Safety program verification checklist:

- Each safety function in the SRS maps to identifiable logic.
- Inputs use the correct discrepancy time, filter times, and test pulse settings.
- Outputs have defined safe states for fault and passivation.
- Restart and reset logic is falling-edge evaluated with a time window, and reset never starts motion.
- No standard PLC logic can set, force, or override a safety output, and forcing of safety I/O is locked.
- Timers and limits (muting, bypass, SS1 delay) are justified by calculation or measurement.
- The program contains no hidden bypass paths, test modes, or leftover debug code.

### Validation Activities

#### Validation by Analysis

Analysis confirms that the design satisfies the requirements without testing every situation. Typical analyses are:

- **FMEA or fault-tree style review** of each channel, to confirm the safe state after each credible single fault.
- **Fault exclusion review**, to make sure every exclusion is justified by the standard's conditions (for example, protected wiring in a control cabinet, or mechanical design margins).
- **Calculation review**, confirming that PL, PFH, and MTTFd calculations use correct operating assumptions and data.
- **Review of environmental suitability**, covering temperature, vibration, ingress, chemicals, and electromagnetic conditions.
- **Review of operating mode logic**, to confirm that no mode weakens a safety function that should remain active.

#### Validation by Testing

Testing covers the cases analysis cannot prove. A good test plan combines:

1. **Functional tests** that apply the normal demand and check the response.
2. **Boundary and timing tests**, such as response time and stopping distance at worst-case speed and load.
3. **Fault injection**, which checks diagnostics and the safe-state reaction.
4. **Negative and misuse tests**, such as reaching around a guard, bridging a switch, or taping down a reset.
5. **Mode and sequence tests**, covering mode switching, power-up, power loss, and communication loss.

#### Fault Lists and Fault Injection

ISO 13849-2 supplies fault lists by technology, and the electrical lists commonly cover the following fault types. The injected fault must not lead to loss of the safety function (or, for Category 2, must be detected before the next demand).

| Fault | Typical Injection | Expected Result |
| --- | --- | --- |
| Open circuit of a conductor | Disconnect one channel wire | Safe state, or fault detected and function maintained by the other channel |
| Short between two conductors | Bridge channel 1 to channel 2 | Detected as cross-fault, or excluded under justified conditions |
| Short to supply or to ground | Connect an input to 24 V or 0 V | Safe state or fault detected |
| Contact welding or stuck relay | Block or bridge a contactor contact | Feedback monitoring detects it, and restart is prevented |
| Loss of supply | Remove 24 V or mains | Safe state, no hazardous motion on return of power |
| Voltage dips and overvoltage | Controlled variation of supply | Safe state or correct operation within specified limits |
| Sensor misalignment or fault | Misalign a door switch or block a light curtain beam | Safe state per design |
| Communication loss | Disconnect a safety fieldbus link | Fail-safe reaction within the watchdog time |
| Wrong parameter or configuration | Load a modified configuration or wrong signature | Error and no release to run |
| Stuck-at or discrepancy on dual-channel input | Hold one channel high and the other low | Discrepancy fault after the configured time, and reset only after cause removal |
| Power-up with faults present | Power on with a fault injected | No enable until the fault is removed and reset |

[Inference] Fault injection must be performed in a way that does not itself endanger the tester. Where a dangerous fault cannot be injected safely, validation by analysis, simulation, or component-level evidence (certificates, data) is used instead.

#### Functional Test Cases per Safety Function

| Safety Function | Test | Expected Result |
| --- | --- | --- |
| Emergency stop | Press each E-stop while the machine runs | Stops with the required stop category, and a separate start is needed after reset. |
| Interlocked guard | Open each guard in each mode | Motion stops or is prevented, and closing the guard does not restart by itself. |
| Guard locking | Request unlock while the machine is running | Unlock only after safe standstill or after a time longer than the worst-case run-down. |
| Light curtain or scanner | Interrupt with a test piece at several positions and speeds | Stop or reduced speed occurs, and no gaps exist in the detection field. |
| Restart interlock | Clear the field with a person still inside the zone | No restart until a monitored manual reset is performed. |
| Muting | Pass correct and incorrect loads or sequences | Muting only for valid sequences, with timeout and fault reaction as designed. |
| Bypass | Attempt without key or mode | Rejected, and time limit applied when allowed. |
| Reset | Short press, long press, held or taped button | No reset is accepted outside the defined time window. |
| STO or safe drive function | Remove either STO channel while the motor runs | Torque is removed and the drive reports the state. |
| Safe speed limit | Exceed the limit under test conditions | Fault reaction occurs within the specified time. |
| Mode selector | Switch modes at various machine states | No motion caused by the switch, and mode-specific safety functions apply. |
| Enabling device | Release and squeeze fully | Motion stops in both cases. |
| Safety fieldbus | Interrupt the link or corrupt a telegram | Fail-safe reaction within the watchdog time. |

#### Response Time and Stopping Performance

Response time and stopping behavior must be measured on the real machine at the worst-case speed, load, and thermal condition. Calculations from datasheets are a starting point, not a substitute.

The total stopping time for a perimeter safeguard is

$$T = t_{sensor} + t_{logic} + t_{output} + t_{stop}$$

and the minimum distance per ISO 13855 is

$$S = K \cdot T + C$$

where $K$ is the approach speed (commonly 2000 mm/s up to 500 mm, and 1600 mm/s above that, with a minimum $S$ of 500 mm) and $C$ depends on the detection capability. For a light curtain with resolution $d$ up to 40 mm, $C = 8(d-14)$ mm.

**Example**

Ten stopping time measurements (ms) were taken at maximum speed and load: 172, 175, 169, 181, 178, 174, 183, 176, 171, 180.

$$\bar{t} = \frac{1759}{10} = 175.9\ \text{ms}$$

The sample standard deviation is

$$s = \sqrt{\frac{188.9}{9}} = 4.58\ \text{ms}$$

A common (but not standard-mandated) practice is to design with the mean plus three standard deviations, or the maximum plus an agreed margin. [Inference] The statistical rule is a design choice and should be defined in the validation plan.

$$t_{stop,design} = 175.9 + 3\cdot4.58 = 189.6\ \text{ms} \approx 190\ \text{ms}$$

The other contributions are illustrative: light curtain response 14 ms, safety controller worst-case response 25 ms (from the vendor's response time tool), and output contactor drop-out 30 ms. The curtain resolution is 30 mm.

$$T = 14 + 25 + 30 + 190 = 259\ \text{ms} = 0.259\ \text{s}$$



$$C = 8\cdot(30-14) = 128\ \text{mm}$$



$$S = 1600\cdot0.259 + 128 = 542.4\ \text{mm}$$

**Output**

| Contribution | Time (ms) |
| --- | --- |
| Sensor (light curtain) | 14 |
| Safety logic (worst case) | 25 |
| Output device | 30 |
| Machine stop (design value) | 190 |
| Total $T$ | 259 |

$S \approx 542\ \text{mm}$ exceeds 500 mm, so $K = 1600\ \text{mm/s}$ is consistent. The installed distance must be at least this value, and it must be re-calculated and re-measured after any change to speed, load, brake, or safety program timing. Verify the formula's conditions in the edition of ISO 13855 applied.

How to measure:

- Use an oscilloscope, logic analyzer, or dedicated safety timing tester for the safety path, not just the standard PLC's cycle counter.
- Measure from the physical trigger (beam interruption or switch actuation) to the physical result (power removal or standstill).
- Repeat enough times to expose variation, and measure at cold and warm conditions where thermal effects matter.
- Record the instrument resolution and uncertainty.

#### Environmental and EMC Considerations

- Check that devices are used within the temperature, humidity, vibration, and ingress limits assumed in the safety data.
- Consider EMC immunity levels suited to safety functions (see IEC 61000-6-7), especially near drives, welders, and radio transmitters. [Unverified] Confirm applicability and edition.
- Verify cable routing and shielding practices for safety signals, particularly beside motor cables.
- Where conditions are harsh, a function that passes at the bench may fail in the field, so site acceptance tests are essential.

### Safety PLC Configuration Control and Acceptance

#### What to Record

| Item | Purpose |
| --- | --- |
| Safety program signature (checksum) | Proves the validated program is the one running. |
| Hardware and firmware versions | Confirms the safety data and certificates still apply. |
| Safety I/O parameters | Input filters, discrepancy times, test pulse settings, and passivation behavior are part of the validated configuration. |
| Safety network addresses and watchdog times | Wrong addressing or watchdog values can defeat a function. |
| Password or access state | Confirms the safety configuration is protected. |
| Date, tester, and test records | Provides traceability. |

#### Acceptance Procedure

1. Compare the signature and versions in the controller with those recorded in the validation report.
2. Confirm that safety configuration protection (password or lock) is active.
3. Check that no forced values or temporary overrides exist.
4. Run the functional tests and fault injection from the validation plan.
5. Record the results, sign them, and archive an offline backup of the validated program.

#### Illustrative Supervision of the Validated Signature

The following is a **standard-controller** diagnostic that supervises a validated state. It is not a safety function, and the true integrity check is done inside the safety controller by its own signature mechanism. Behavior and available diagnostic data vary by platform.

```pascal
FUNCTION_BLOCK FB_SafetyConfigCheck
VAR_INPUT
    ActualSignature   : DWORD;  // from the safety CPU diagnostics
    ExpectedSignature : DWORD;  // recorded at validation, held in protected storage
    FirmwareOK        : BOOL;   // firmware version matches validation record
    ForcedValuesFound : BOOL;   // any forced variable detected by diagnostics
    ResetAlarm        : BOOL;   // authorized acknowledgment
END_VAR
VAR_OUTPUT
    ConfigMatch   : BOOL;
    ValidationLost: BOOL;       // latched alarm, machine should not run in production
END_VAR
VAR
    rAck : R_TRIG;
END_VAR

rAck(CLK := ResetAlarm);

ConfigMatch := (ActualSignature = ExpectedSignature) AND FirmwareOK AND (NOT ForcedValuesFound);

IF NOT ConfigMatch THEN
    ValidationLost := TRUE;     // latch until revalidation is recorded
END_IF;

// Acknowledge only when the configuration matches again and an authorized reset is given
IF rAck.Q AND ConfigMatch THEN
    ValidationLost := FALSE;
END_IF;
```

#### Illustrative Response Time Logger for Test Mode

A standard PLC can only measure with its cycle resolution, so this logger is useful for trend checks and quick screening. The reference measurement for validation uses external instruments.

```pascal
FUNCTION_BLOCK FB_ResponseTimeLogger
VAR_INPUT
    Trigger     : BOOL;   // test stimulus applied
    SafeStateFb : BOOL;   // feedback that the safe state has been reached
    ClearLog    : BOOL;
END_VAR
VAR_OUTPUT
    LastTime_ms : DINT;
    MaxTime_ms  : DINT;
    MinTime_ms  : DINT := 16#7FFFFFFF;
    Count       : INT;
    Timeout     : BOOL;
END_VAR
VAR
    State  : INT := 0;    // 0 idle, 1 measuring, 2 wait for release
    tMeas  : TON;
    rTrig  : R_TRIG;
END_VAR
VAR CONSTANT
    T_TIMEOUT : TIME := T#2s;
END_VAR

rTrig(CLK := Trigger);
tMeas(IN := (State = 1), PT := T_TIMEOUT);

IF ClearLog THEN
    Count := 0;
    MaxTime_ms := 0;
    MinTime_ms := 16#7FFFFFFF;
    Timeout := FALSE;
END_IF;

CASE State OF
    0:
        IF rTrig.Q THEN
            Timeout := FALSE;
            State := 1;
        END_IF;

    1:
        IF SafeStateFb THEN
            LastTime_ms := TIME_TO_DINT(tMeas.ET);
            Count := Count + 1;
            IF LastTime_ms > MaxTime_ms THEN MaxTime_ms := LastTime_ms; END_IF;
            IF LastTime_ms < MinTime_ms THEN MinTime_ms := LastTime_ms; END_IF;
            State := 2;
        ELSIF tMeas.Q THEN
            Timeout := TRUE;
            State := 2;
        END_IF;

    2:
        IF NOT Trigger THEN
            State := 0;
        END_IF;
END_CASE;
```

### Periodic Testing and Maintenance

Validation at commissioning does not last forever. Components wear, wiring loosens, and people modify things.

| Activity | Purpose |
| --- | --- |
| Scheduled replacement | Replace wear-dependent components (such as contactors) at or before $T_{10d}$, as assumed in the calculation. |
| Proof test | Reveal dangerous undetected failures, at the interval assumed in the safety data and the risk assessment. |
| Functional test of safeguards | Verify detection and stopping on a defined schedule (for example, daily checks by the operator and periodic detailed tests by maintenance). |
| Brake and holding test | Confirm brake holding torque where a brake is part of the function. |
| Inspection for defeat | Look for jumpers, taped switches, spare actuators, and unauthorized modifications. |
| Stopping time re-measurement | Confirm that stopping time and distance have not degraded. |
| Backup and signature check | Confirm the safety program and configuration still match the validated record. |

The proof test must cover the failure modes that diagnostics do not. [Inference] A test interval that is too long can invalidate the PL or SIL claim, because the calculation assumed regular detection of those failures.

### Change Management and Revalidation

Any change to hardware, software, parameters, firmware, layout, speeds, loads, tooling, or operating procedures can invalidate earlier validation.

```mermaid
flowchart TD
    A["Change requested: hardware, software, parameter, firmware, layout, or process"] --> B["Impact analysis: which safety functions and assumptions are affected?"]
    B --> C{"Safety function affected?"}
    C -- "No" --> D["Document rationale and record the change"]
    C -- "Yes" --> E["Update SRS, design, and verification calculations"]
    E --> F["Define regression and revalidation scope"]
    F --> G["Implement change under change control, with a safe working procedure"]
    G --> H["Verify and test affected functions plus interfaces"]
    H --> I{"All results acceptable?"}
    I -- "No" --> J["Correct and repeat"]
    J --> H
    I -- "Yes" --> K["Update signature, backups, documents, and validation report"]
    K --> L["Release for operation"]
```

Typical revalidation triggers:

- Replacement of a safety device with a different model or firmware version.
- Any edit of the safety program, even a small one, because a signature change invalidates the earlier evidence.
- Changes of stopping behavior (new load, new brake, different drive tuning).
- Layout changes that affect safe distances or sensor fields.
- New operating modes, new tasks, or changes to muting, bypass, or reset logic.
- Network changes affecting safety communication or cybersecurity measures.

The regression scope should include the changed function, the functions that share inputs, outputs, or logic with it, and the interfaces to other systems.

### Documentation and Traceability

#### Traceability Matrix

A traceability matrix connects each requirement to its design element, verification evidence, and validation test.

| Req. ID | Requirement | Design Element | Verification Evidence | Validation Test | Result |
| --- | --- | --- | --- | --- | --- |
| SF-01 | Opening guard G1 stops the machine within 300 ms, PL d or higher | Dual-channel switch, safety controller, contactors K1 and K2 | PL calculation sheet, wiring check | VT-01 functional test, VT-02 response time | Pass |
| SF-02 | Closing G1 does not restart the machine | Restart interlock with monitored manual reset | Logic review | VT-03 reset behavior | Pass |
| SF-03 | Contactor welding detected before next cycle | Feedback monitoring on K1 and K2 | Schematic review | VT-04 fault injection on K1 feedback | Pass |
| SF-04 | Door lock released only at standstill | Guard locking with safe standstill signal | Drive safety manual, parameters | VT-05 unlock at speed | Pass |

#### Validation Report Contents

- Identification of the machine, safety functions, and the revision of the SRS.
- Description of the validation plan, methods, and independence of the validators.
- Reference to the verification results (calculations, reviews).
- Test equipment list with calibration status.
- Software, firmware, and parameter identification, including signatures.
- Test records with conditions, results, deviations, and corrective actions.
- Fault exclusions with justification.
- Conclusion on whether the required PL or SIL and other requirements are met.
- Residual issues and any conditions of use.
- Signatures, dates, and archiving location.

The evidence feeds the technical file, the user information, and, where applicable, the declaration of conformity.

### Common Errors

| Error | Consequence | Correction |
| --- | --- | --- |
| Validation done by the designer only | Blind spots go unnoticed | Use an independent validator or reviewer. |
| Calculating PL from default or optimistic data | Overstated integrity | Use real operating assumptions and certified data. |
| Skipping fault injection | Diagnostics never proven | Test the faults in the validation plan. |
| Stopping time taken from the datasheet only | Safe distance too short | Measure on the machine at worst-case conditions. |
| Fault exclusions without justification | Hidden weakness | Document each exclusion against the standard's conditions. |
| Not recording the safety signature | Cannot prove the running program is the validated one | Record and supervise the signature. |
| Testing only the normal case | Misuse and edge cases fail in the field | Include boundary, negative, and misuse tests. |
| No scheduled replacement of wear parts | Actual MTTFd falls below the calculated value | Define replacement intervals from $T_{10d}$. |
| Forgetting revalidation after small changes | Unknown safety performance | Apply change management with impact analysis. |
| Tests done in one mode only | A mode weakens a function unnoticed | Test every mode and mode transition. |
| Forced I/O left active | Uncontrolled bypass | Verify that no forcing exists and that forcing of safety I/O is locked. |
| Validation report without traceability | Evidence cannot be audited | Maintain a requirement-to-test traceability matrix. |
| Ignoring environmental conditions | Field failures that bench tests did not show | Verify at the site with real conditions. |

**Key Points**

- Verification checks that each lifecycle step meets its specification, while validation checks that the finished safety function achieves the required risk reduction on the real machine.
- Verification uses reviews, calculations, and analysis. Validation combines analysis with functional tests, response time and stopping measurements, and fault injection.
- For the ISO 13849-1 route, the achieved PL depends on Category, MTTFd, DCavg, CCF, and software measures, and it is compared with the required PL from the risk assessment.
- Wear-dependent components need a replacement interval derived from $T_{10d}$, because the calculation assumes components are replaced before wear-out.
- Stopping time and safe distance must be based on measurements at worst-case speed, load, and temperature, with a defined statistical or margin rule.
- Fault lists by technology guide fault injection, and every fault exclusion needs a justification.
- The safety program signature, firmware versions, and parameters define the validated state, and any change requires an impact analysis and appropriate revalidation.
- Independence of validation, traceability from requirement to test, and a complete validation report make the evidence auditable.
- Periodic proof tests, inspection for defeat, and re-measurement keep the validated state valid during operation.

**Conclusion**

Safety verification and validation turn design intent into evidence. Verification confirms that every step from requirements to implementation is correct and consistent with the calculations behind the claimed PL or SIL. Validation confirms that the real machine behaves safely under normal demands, boundary conditions, misuse, and faults. For PLC-based machinery, that means checking the wiring, the safety program, the configuration signature, the response times, the stopping distance, and the behavior of reset, restart, and mode functions. The work does not end at commissioning, because wear, changes, and human behavior continue to affect the safety function, so periodic tests, replacement schedules, and change management preserve the validated state. Verify all parameters, formulas, thresholds, and clause references against the current editions of the standards and the specific product documentation for the application.

**Related Topics**

- Risk assessment and risk estimation methods (ISO 12100, risk graphs)
- Performance Level determination and verification (ISO 13849-1) and SIL (IEC 62061)
- Software tools for PL and SIL calculation (for example, SISTEMA) and their data libraries
- Safety function block libraries and certified safety instructions (PLCopen Safety)
- Safe distance calculation and safeguard positioning (ISO 13855)
- Muting, bypass, and reset function design and testing
- Safe Torque Off and safe drive function commissioning (IEC 61800-5-2)
- Robot cell validation and collaborative contact measurements (ISO 10218)
- Interlocking device selection and defeat resistance (ISO 14119)
- Safety network commissioning and fail-safe reaction testing (PROFIsafe, CIP Safety, FSoE)
- Cybersecurity for safety systems (IEC 62443) and protection of validated configurations
- Functional safety assessment, audits, and organizational competence
- Technical file, declaration of conformity, and CE marking under the Machinery Directive and Regulation
- Proof test design, maintenance planning, and lifecycle management of safety functions