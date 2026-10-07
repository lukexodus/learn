## ISO 13849 and IEC 62061 Functional Safety for Tooling


### Purpose and Scope

**Functional safety** is the part of machine safety that depends on a control system performing a specified safety function correctly, including when components fail. For robot end-effectors and tooling, the relevant safety functions include "hold the workpiece when power or air is lost," "do not release the tool from the changer while it is loaded," "remove power from a spindle or screwdriver when a guard opens," and "limit gripping force or speed in a shared workspace."

Two standards define how such functions are designed and quantified for machinery:

| Standard | Title (short form) | Rating scale | Typical user |
| --- | --- | --- | --- |
| **ISO 13849-1** (with ISO 13849-2 for validation detail) | Safety of machinery: Safety-related parts of control systems | **Performance Level (PL a to e)** | Designers of pneumatic, hydraulic, mechanical, and electrical control systems; component makers |
| **IEC 62061** | Safety of machinery: Functional safety of safety-related control systems | **Safety Integrity Level (SIL 1 to 3)** | Designers of electrical, electronic, and programmable systems |

ISO 13849-1:2023 is the fourth edition and replaced the 2015 edition. It was published in April 2023 and brought in material from ISO 13849-2:2012, giving the document a new structure. IEC 62061:2021 is the second edition, and its current edition now includes non-electrical technologies, a functional safety management plan, and references to security standards. [linkedin](https://www.linkedin.com/pulse/changes-iso-138492023-martin-kidman-ph-d-)[61508](https://61508.org/wp-content/uploads/2024/11/09A-T6A-Symposium-Presentation-IEC-62061-and-ISO-13849.pdf)

**Key Points**

- Both standards answer the same question: given a **required** level of risk reduction for a safety function, does the **achieved** reliability of the implementing control system meet it?
- ISO 13849-1 is the more common choice for **pneumatic and mechatronic tooling** (grippers, vacuum generators, changer lock circuits) because it handles non-electrical components and uses B10d component data. IEC 62061 is often chosen for programmable electronic systems and with certified safety controllers.
- Subsystems developed under one standard can generally be used under the other, since the two have been aligned on methodology, terms, and cross-use.
- Neither standard defines which safety functions a tool needs. That comes from the **risk assessment** of the robot application (for example under ISO 10218-2 and ISO 12100).
- Edition details, numerical bands, and clause numbers change over time. Verify against the current published text and the applicable legal framework.

### Where Tooling Fits in the Safety Framework

The industrial robot safety standards (ISO 10218-1 for the robot and ISO 10218-2 for the robot application and cell) require safety-related control functions to meet a stated reliability. The 2025 revision of ISO 10218 moved from general references to full adoption and integration of the current editions of these horizontal standards, specifically ISO 13849-1:2023 and IEC 62061:2021, with criteria for Performance Level and Safety Integrity Level that differ by robot class (Class I and Class II). [arxiv](https://arxiv.org/pdf/2602.17822)

Responsibility for tooling safety functions typically splits as follows:

| Party | Role |
| --- | --- |
| Tool and changer manufacturer | Provides safety-relevant data (B10d, PFH or PL of safety components, lock behavior on power loss) |
| System integrator | Defines the tool's safety functions in the application risk assessment, designs or selects the safety-related control, validates it |
| Robot manufacturer | Provides robot safety functions and tool-flange safety interfaces |
| End user | Maintains the safety function: inspection, replacement intervals, change control |

### Core Concepts

#### Safety-Related Part of a Control System (SRP/CS)

An **SRP/CS** is the chain of components that implements one safety function, from the point where a demand is detected to the point where the hazard is controlled. It is modeled as three **subsystems**:

| Subsystem | Role | Tooling examples |
| --- | --- | --- |
| Input | Detects the demand or state | Gripper-closed sensor, changer lock sensors, vacuum or pressure switch, guard interlock, tool-ID reader |
| Logic | Evaluates inputs and decides | Safety relay, safety PLC, robot safety controller, safety drive |
| Output | Acts on the hazard | Safety valve, contactor, safe torque off (STO) input of a drive, brake |

(svg_diagram) Tooling safety function as input, logic, and output subsystems

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="sans-serif" font-size="13">
<title>(svg_diagram) Tooling safety function structure</title>
<rect x="10" y="10" width="760" height="280" fill="#fafafa" stroke="#999" />
<text x="20" y="32" font-weight="bold">(svg_diagram) Safety function: input, logic, output (two-channel)</text>
<rect x="30" y="60" width="190" height="60" fill="#dbeafe" stroke="#1d4ed8" />
<text x="42" y="85">Input channel 1</text>
<text x="42" y="105" font-size="11">Lock sensor A</text>
<rect x="30" y="150" width="190" height="60" fill="#dbeafe" stroke="#1d4ed8" />
<text x="42" y="175">Input channel 2</text>
<text x="42" y="195" font-size="11">Lock sensor B</text>
<rect x="300" y="90" width="190" height="90" fill="#dcfce7" stroke="#15803d" />
<text x="312" y="115">Logic</text>
<text x="312" y="135" font-size="11">Safety controller</text>
<text x="312" y="155" font-size="11">Cross-check, diagnostics</text>
<rect x="570" y="60" width="180" height="60" fill="#fef9c3" stroke="#a16207" />
<text x="582" y="85">Output channel 1</text>
<text x="582" y="105" font-size="11">Safety valve A</text>
<rect x="570" y="150" width="180" height="60" fill="#fef9c3" stroke="#a16207" />
<text x="582" y="175">Output channel 2</text>
<text x="582" y="195" font-size="11">Safety valve B</text>
<line x1="220" y1="90" x2="300" y2="115" stroke="#000" stroke-width="2" />
<line x1="220" y1="180" x2="300" y2="155" stroke="#000" stroke-width="2" />
<line x1="490" y1="115" x2="570" y2="90" stroke="#000" stroke-width="2" />
<line x1="490" y1="155" x2="570" y2="180" stroke="#000" stroke-width="2" />
<line x1="395" y1="180" x2="395" y2="240" stroke="#be185d" stroke-width="2" stroke-dasharray="5,4" />
<rect x="300" y="240" width="190" height="36" fill="#fce7f3" stroke="#be185d" />
<text x="312" y="263" font-size="12">Diagnostics and test (DC)</text>
</svg>

#### Required Versus Achieved Level

| Step | Question | Result |
| --- | --- | --- |
| Specify | What must the function do, in what time, and what is the safe state? | Safety requirements specification (SRS) |
| Determine required level | How much risk reduction does this function need? | **PLr** (required performance level) or required **SIL** |
| Design and calculate | What reliability does the proposed implementation achieve? | Achieved **PL** or **SIL**, with PFH |
| Compare | Achieved at least equal to required? | Pass or redesign |
| Validate | Does the built system actually do what the SRS says, including under faults? | Validation report |

A practical point from the 2023 edition: a system should be described by its Performance Level and probability of dangerous failure (or SIL under IEC 62061), with category treated as a way to reach a subsystem's PL rather than as a stand-alone specification. [gt-engineering](https://www.gt-engineering.it/en/technical-standards/en-iso-standards/en-iso-13849-1-performance-level-estimation/iso-13849-1-new-edition-2023/)

#### Required Level Determination

ISO 13849-1 has long used a **risk graph** based on three parameters:

| Parameter | Values |
| --- | --- |
| S: severity of injury | S1 slight (normally reversible), S2 serious (normally irreversible, including death) |
| F: frequency and duration of exposure | F1 seldom to less often or short, F2 frequent to continuous or long |
| P: possibility of avoiding the hazard | P1 possible under specific conditions, P2 scarcely possible |

The classic graph maps combinations as follows (the 2023 edition and IEC 62061:2021 revise how the required level is determined, so confirm the method in the current text):

| S | F | P | PLr |
| --- | --- | --- | --- |
| S1 | F1 | P1 | a |
| S1 | F1 | P2 | b |
| S1 | F2 | P1 | b |
| S1 | F2 | P2 | c |
| S2 | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

Both standards changed their methodology for defining the required safety level, changed application-software requirements depending on complexity and language, and allowed subsystems developed under one standard to be used in the other. IEC 62061:2021 uses a matrix approach and, as reported, its table can also give PLr values alongside the required SIL. [pilz](https://www.pilz.com/en-TH/support/law-standards-norms/functional-safety)[linkedin](https://www.linkedin.com/pulse/changes-iso-138492023-martin-kidman-ph-d-)

#### Performance Level and PFH

The quantitative backbone of both standards is the **average frequency of dangerous failure per hour (PFH)**, also written PFHd in earlier editions. The 2023 edition dropped the subscript D, so the term is now simply PFH. [linkedin](https://www.linkedin.com/pulse/changes-iso-138492023-martin-kidman-ph-d-)

| PL | PFH range (per hour) | Approximate SIL band (IEC 62061 / IEC 61508, high demand) |
| --- | --- | --- |
| a | $10^{-5} \le PFH < 10^{-4}$ | Below SIL 1 |
| b | $3\times10^{-6} \le PFH < 10^{-5}$ | SIL 1 band |
| c | $10^{-6} \le PFH < 3\times10^{-6}$ | SIL 1 band |
| d | $10^{-7} \le PFH < 10^{-6}$ | SIL 2 band |
| e | $PFH < 10^{-7}$ (older editions state a lower bound of $10^{-8}$) | SIL 3 band: $10^{-8} \le PFH < 10^{-7}$ |

The correspondence between PL and SIL is by PFH band only, and each standard also imposes its own architectural and systematic-capability rules, so PL and SIL are not interchangeable labels. A recent comparison source notes it is better to describe PL/SIL relationships as correspondence between safety-integrity regions and PFH requirements than as a perfect one-to-one equivalence. [industrialsafetysensor](https://industrialsafetysensor.com/blog/iso-13849-performance-level/)

### ISO 13849-1 Design Method

#### Parameters That Determine the Achieved PL

| Parameter | Meaning | Typical values |
| --- | --- | --- |
| Category (B, 1, 2, 3, 4) | Structural pattern and fault behavior of a subsystem | B: basic; 1: well-tried components; 2: single channel with periodic test; 3: two channels, single fault does not lose the function; 4: two channels, accumulation of faults tolerated |
| MTTFd | Mean time to dangerous failure of a channel, in years | Low 3 to under 10; medium 10 to under 30; high 30 to 100 (capped at 100 years per channel) |
| DCavg | Average diagnostic coverage | None under 60%; low 60% to under 90%; medium 90% to under 99%; high 99% or more |
| CCF | Common cause failure measures | A minimum score (65 points in the established method) is required for categories 2, 3, and 4 |
| Systematic failure measures | Design, software, and process measures | Defined in the standard's annexes and software clauses |

General limits on what each category can reach: Category B up to PL b, Category 1 up to PL c, Category 2 up to PL d, Category 3 up to PL e (with sufficient DC and MTTFd), Category 4 up to PL e. Exact PL values for combinations of category, MTTFd, and DCavg come from the standard's tables or from calculation tools.

The 2023 edition also contains an alternative procedure to determine PL or PFH without MTTFd, which is aimed at cases where component failure data is unavailable. Some practitioners have criticized parts of the 2023 edition, notably its new EMC annex, and recommend careful evaluation before adopting those methods [Opinion from a practitioner commentary, not an official position]. [linkedin](https://www.linkedin.com/pulse/changes-iso-138492023-martin-kidman-ph-d-)[machinerysafety101](https://machinerysafety101.com/2023/05/01/do-not-use-iso-13849-1-2023/)

#### Component Data: B10d and MTTFd

For components that wear with operations, such as valves, relays, and mechanical sensors, the manufacturer gives **B10d**: the number of cycles at which 10 percent of components fail dangerously. MTTFd is derived from B10d and the application's operating frequency:

$$n_{op} = \frac{d_{op}\cdot h_{op}\cdot 3600}{t_{cycle}}$$



$$MTTF_d = \frac{B_{10d}}{0.1\cdot n_{op}}$$

where $n_{op}$ is operations per year, $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day, and $t_{cycle}$ is the time between operations in seconds. For series components in one channel:

$$\frac{1}{MTTF_{d,channel}} = \sum_i \frac{1}{MTTF_{d,i}}$$

A wear-limited component also has a **T10d** (the time at which 10 percent have failed dangerously), given by:

$$T_{10d} = \frac{B_{10d}}{n_{op}}$$

If $T_{10d}$ is shorter than the assumed mission time (commonly 20 years), the component must be replaced at or before $T_{10d}$, and that interval must appear in the maintenance instructions.

For subsystems combined in series, the total PFH is the sum:

$$PFH_{total} = \sum_k PFH_k$$

and the achieved PL of the combination is limited by the lowest subsystem PL as well as by the band in which the summed PFH falls.

#### Example: MTTFd, T10d, and PL for a Changer Lock Function

The inputs are illustrative. Real values come from component data sheets, certified safety-device data, and the application's actual duty cycle.

```python
def n_op(d_op, h_op, t_cycle_s):
    """Operations per year."""
    return d_op * h_op * 3600.0 / t_cycle_s

def mttfd_from_b10d(b10d, nop):
    """MTTFd in years from B10d (cycles) and operations per year."""
    return b10d / (0.1 * nop)

def channel_mttfd(values):
    """Series combination of MTTFd values (years), capped at 100 years."""
    return min(100.0, 1.0 / sum(1.0 / v for v in values))

def t10d(b10d, nop):
    return b10d / nop

def mttfd_class(m):
    if m < 3:   return "below low (not allowed)"
    if m < 10:  return "low"
    if m < 30:  return "medium"
    return "high"

def pl_from_pfh(pfh):
    if pfh >= 1e-4: return "none"
    if pfh >= 1e-5: return "a"
    if pfh >= 3e-6: return "b"
    if pfh >= 1e-6: return "c"
    if pfh >= 1e-7: return "d"
    return "e"

nop = n_op(d_op=250, h_op=16, t_cycle_s=36.0)         # tool-lock operations per year
valve  = mttfd_from_b10d(15e6, nop)                   # illustrative B10d
sensor = mttfd_from_b10d(5e6, nop)                    # illustrative B10d
chan   = channel_mttfd([valve, sensor])               # two series elements, one channel

print(f"n_op = {nop:,.0f} cycles/yr")
print(f"MTTFd valve = {valve:.1f} y, sensor = {sensor:.1f} y")
print(f"Channel MTTFd = {chan:.1f} y -> {mttfd_class(chan)}")
print(f"T10d: valve {t10d(15e6, nop):.1f} y, sensor {t10d(5e6, nop):.1f} y")

# Illustrative subsystem PFH values (per hour), e.g., from vendor data or a calculation tool
pfh_total = 2.5e-7 + 1.0e-7 + 3.0e-7                   # input + logic + output
print(f"Total PFH = {pfh_total:.2e} -> PL {pl_from_pfh(pfh_total)}")
```

**Output**



```
n_op = 400,000 cycles/yr
MTTFd valve = 375.0 y, sensor = 125.0 y
Channel MTTFd = 93.8 y -> high
T10d: valve 37.5 y, sensor 12.5 y
Total PFH = 6.50e-07 -> PL d
```

The result illustrates a common finding: a function can reach a PL d band while one wear component has a T10d shorter than the 20-year mission time, which creates a **mandatory replacement interval** for that component. The PFH values in this example are assumed, and a real PL claim also requires that the category, diagnostic coverage, common cause failure score, and systematic measures be satisfied, not only the PFH sum.

### IEC 62061 Design Method

IEC 62061 treats the safety function as a **safety-related control system (SCS)** made of subsystems built from subsystem elements, and works in terms of PFH and SIL.

| Concept | Meaning |
| --- | --- |
| Safety function and SRCF | A safety-related control function specified with its required SIL |
| Subsystem | Part of the SCS that can be assigned a PFH and a maximum SIL |
| Basic subsystem architectures | Standard patterns (commonly labeled A to D) covering single and dual channel structures with or without diagnostic functions |
| Failure rate $\lambda_D$ | Dangerous failure rate of an element, from data sheets, B10d-derived values, or prediction methods |
| $\beta$ | Common cause failure factor for redundant channels |
| Systematic capability | Confidence in the absence of systematic faults, assessed by design rigor, process, and software methods |
| Functional safety management | Planning, verification, and documentation activities across the lifecycle |

As reported, the 2021 edition renamed the former "SIL claim limit" to the "maximum SIL" of a subsystem. For a simple single-channel subsystem the dangerous failure contribution is approximately $PFH \approx \lambda_D$. For a two-channel subsystem with a common cause factor, a widely used approximation is: [dadisick](https://www.dadisick.com/blog/ISO-13849-1-vs-IEC-62061-Choosing-the-Right-Functional-Safety-Standard-for-Your-Machine_b32133)

$$PFH \approx (1-\beta)^2\,\lambda_D^2\,T_1 + \beta\,\lambda_D$$

where $T_1$ is the proof-test interval or lifetime. This expression is a simplified teaching form and the standard's own formulas, including diagnostic terms for architectures with diagnostics, must be used for a real claim [Inference].

The safety function's total PFH is the sum of its subsystem PFH values, and the achieved SIL is the lowest of the subsystems' maximum SILs and the SIL implied by the summed PFH.

**SIL bands (high demand or continuous mode):**

| SIL | PFH (per hour) |
| --- | --- |
| 1 | $10^{-6} \le PFH < 10^{-5}$ |
| 2 | $10^{-7} \le PFH < 10^{-6}$ |
| 3 | $10^{-8} \le PFH < 10^{-7}$ |

### Comparison and Choosing a Standard

| Aspect | ISO 13849-1 | IEC 62061 |
| --- | --- | --- |
| Output metric | PL (a to e) with PFH | SIL (1 to 3) with PFH |
| Technology fit | Mechanical, pneumatic, hydraulic, electrical, electronic | Electrical, electronic, programmable; the current edition also admits non-electrical elements |
| Architecture method | Categories B, 1, 2, 3, 4 with MTTFd, DCavg, CCF | Basic subsystem architectures with $\lambda_D$, diagnostics, $\beta$ |
| Typical component data | B10d, MTTFd, PL and PFH from vendor | $\lambda_D$, SIL CL or maximum SIL, PFH from vendor |
| Software | Use-case-based requirements (2023) | Use-case-based, independence of verification required (2021) |
| Management | Functional safety management addressed in the current edition | Functional safety management plan is a core element |
| Tools | Calculation tools such as SISTEMA are widely used | Vendor tools and spreadsheets; certified component data |
| Typical tooling use | Pneumatic grippers, vacuum, changer lock circuits, mixed technology | Safety-programmable logic, safe drives, networked safety I/O |

In practice, a tooling safety function often combines both: pneumatic and mechanical elements assessed under ISO 13849-1, and certified electronic safety devices that carry a PL or SIL and PFH value from their manufacturer.

### Typical Tooling Safety Functions

The PLr values below are **placeholders for illustration**. Each must be derived from the actual application risk assessment.

| Safety function | Trigger | Safe state | Typical implementation | Notes |
| --- | --- | --- | --- | --- |
| Hold workpiece on loss of power or air | Power or pressure loss, emergency stop | Gripper retains grip | Spring-closed or self-locking gripper, holding valve, check valve, mechanical lock | Mechanical holding may allow fault exclusions if justified by the standard's rules and validated |
| Prevent tool release from changer | Unlock command while loaded or robot moving | Tool remains locked | Positive mechanical lock, dual lock-state sensors, interlock with robot state | Sensors and logic form part of the safety function |
| Verify tool present and locked before motion | Start or restart of motion | Motion inhibited | Dual-channel lock and tool-present sensing, tool identification | Often a permissive for robot enable |
| Safe removal of tool power | Guard open, protective stop, emergency stop | Tool de-energized | STO on drive, safety contactor, safe valve exhaust | Stored energy such as pneumatic pressure must be dissipated or contained |
| Vacuum hold retention | Loss of vacuum supply | Part remains held for a defined time | Vacuum reservoir, check valve, vacuum monitoring | Monitoring threshold and time are part of the SRS |
| Gripper force or speed limiting in collaborative use | Contact with a person | Force and pressure within limits | Inherently limited actuator, or safety-rated force and speed monitoring | Limits depend on tool geometry, mass, and the collaboration type |
| Safe stop propagation | Emergency stop or protective stop from robot or cell | All tool hazards controlled | Safety-rated connection from the robot safety controller to tool circuits | Must work across the changer interface |

#### Communication of Safety Signals to the Tool

When tool safety signals travel over a network, the safety protocol uses a **black-channel approach**: the safety layer assumes the underlying network is untrusted and adds its own CRC, sequence counters, time-outs, and addressing. ISO 10218-1:2025 addresses this by defining transmission network categories according to IEC 62280 and requiring countermeasures against data corruption, delay, and message masking. In the tooling context, the safety function's PFH budget must include the safety communication contribution, and tool-side safety I/O must be rated for the function it serves. [arxiv](https://arxiv.org/pdf/2602.17822)

### Design Workflow

```mermaid
flowchart TD
    A["Application risk assessment identifies tool hazards"] --> B["Define each safety function: trigger, safe state, response time"]
    B --> C["Determine required level: PLr or required SIL"]
    C --> D["Select architecture: input, logic, output subsystems"]
    D --> E["Collect component data: B10d, PFH, PL, SIL, lambda_D, diagnostics"]
    E --> F["Compute achieved PL or SIL and total PFH"]
    F --> G{"Achieved level at least required level?"}
    G -- "No" --> H["Improve: redundancy, diagnostics, better components, shorter replacement interval"]
    H --> D
    G -- "Yes" --> I["Check systematic measures, software, EMC, communication"]
    I --> J["Validate on built system including fault injection"]
    J --> K["Document: SRS, calculations, test report, maintenance intervals"]
    K --> L["Operate and maintain: replace at T10d, manage changes, re-verify"]
```

### Validation and Documentation

Validation confirms that the implemented control system meets the safety requirements specification. The 2023 edition of ISO 13849-1 contains a validation process that was moved over from ISO 13849-2 and given more detail, although fault lists, fault exclusion rules, and many method details still live in ISO 13849-2:2012 [verify against the current texts]. [gt-engineering](https://www.gt-engineering.it/en/technical-standards/en-iso-standards/en-iso-13849-1-performance-level-estimation/iso-13849-1-new-edition-2023/)

| Validation activity | Typical content for tooling |
| --- | --- |
| Review and analysis | Compare design to SRS; check fault lists and fault exclusions; check component data and conditions of use |
| Functional testing | Test each safety function: trigger, safe state reached, response time measured |
| Fault injection | Remove a sensor signal, short or open a channel, block a valve, interrupt communication; confirm safe reaction |
| Power and air loss tests | Confirm gripper and lock behavior on loss of electrical power and compressed air |
| Environmental checks | Temperature, vibration, contamination, and EMC conditions match component ratings |
| Documentation | SRS, architecture diagrams, calculations, component certificates, test records, instructions for use and maintenance |

**Maintenance obligations** that follow from the calculation: replacement at T10d for wear components, periodic function tests for lower-category architectures, inspection of mechanical locks and sensors, and change control so that a modified tool or changed cycle rate triggers a re-calculation.

### Regulatory and Standards Status

| Item | Status as reported by recent sources |
| --- | --- |
| ISO 13849-1:2023 | Fourth edition, published April 2023 |
| EN ISO 13849-1:2023 | Published in the EU Official Journal in May 2024 under the Machinery Directive, replacing EN ISO 13849-1:2015 with a transition period until 15 May 2027 |
| IEC 62061:2021 and EN IEC 62061:2021 | Published in 2021 and 2022 respectively, and harmonized to the Machinery Directive in April 2022 |
| IEC 62061 amendments | Amendment 1 published in 2024; an Amendment 2 is mentioned by one secondary source [Unverified] |
| Machinery Regulation (EU) 2023/1230 | Applies from 20 January 2027, replacing the Machinery Directive; the relevant harmonized standards are expected to carry over with minor adjustments, but presumption of conformity should be checked in the official list at the time of use [Unverified] [pilz](https://www.pilz.com/en-TH/support/law-standards-norms/functional-safety)[pilz](https://www.pilz.com/en-TH/support/law-standards-norms/functional-safety) |

Legal requirements are jurisdiction-specific, and this reference does not constitute legal or compliance advice.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Specifying a safety function by category alone | The standard treats category as a means to reach a PL, not as a requirement in itself |
| Using MTTFd without checking the actual operating frequency | Overstated component life, and missing replacement intervals |
| Ignoring T10d | A wear component fails earlier than the assumed mission time |
| Treating lock-state or tool-present sensors as non-safety | A safety function silently depends on components with no PL or SIL |
| Summing PFH but ignoring the lowest subsystem PL, category rules, CCF, or systematic measures | Claimed PL or SIL is not supportable |
| Assuming a vendor's PL or SIL applies in a different configuration | Component data depends on conditions of use, such as load, cycle rate, and diagnostics |
| Relying on a fault exclusion without justification | Fault exclusions are valid only under conditions stated in the standard, with documented rationale |
| No validation of power-loss and communication-loss behavior | Safe state is assumed but never demonstrated |
| Not re-calculating after a change in duty cycle, tool, or supplier | Previous results no longer hold |
| Mixing PL and SIL as interchangeable labels | Loses architectural and systematic-capability requirements of the standard in use |

### Conclusion

ISO 13849-1 and IEC 62061 provide the quantitative framework for showing that a tooling safety function is reliable enough for the risk it addresses. For end-effectors, the practical sequence is to define each safety function and its safe state from the application risk assessment, set the required level, build the function from input, logic, and output subsystems with suitable architecture and diagnostics, compute the achieved PL or SIL from component data and operating frequency, and then validate by test, including fault injection and loss of power or air. The duty cycle drives the numbers: wear components with a short T10d create replacement obligations that must be carried into maintenance instructions. All details here should be verified against the current editions of the standards and the applicable legal framework before use.

### Related Topics

- ISO 12100 risk assessment and risk reduction method
- ISO 13849-2 validation, fault lists, and fault exclusions
- IEC 61508 and systematic capability of programmable components
- SISTEMA and other PL calculation tools
- Safe torque off, safe brake control, and safety drives for powered tools
- Black-channel safety communication protocols for tool-side safety I/O
- ISO 10218-1 and ISO 10218-2 robot and application safety requirements
- Tool changer lock monitoring and tool identification
- Pneumatic safety circuits: holding valves, check valves, exhaust, and pressure dissipation
- Machinery Regulation (EU) 2023/1230 conformity assessment