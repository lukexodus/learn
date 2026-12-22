## Machinery Safety Standards (ISO 12100, ISO 13849, IEC 62061)


### Definition and Scope

**Machinery safety standards** are the consensus documents that define how a machine's hazards are identified, how the risk is judged and reduced, and how the safety-related parts of the control system must be designed, verified, and validated. Three standards form the technical core for PLC-controlled machines:

| Standard | Role | One-line summary |
| --- | --- | --- |
| **ISO 12100:2010** | Type A (basic) | The method: limits of the machine, hazard identification, risk estimation and evaluation, and the three-step risk reduction hierarchy |
| **ISO 13849-1 / -2** | Type B1 (generic safety aspects) | The control-system design rules, expressed in **Performance Level (PL)**, with Part 2 covering validation |
| **IEC 62061** | Type B1 (generic safety aspects) | The control-system design rules, expressed in **Safety Integrity Level (SIL)** and probability of dangerous failure per hour (PFH) |

A **Programmable Logic Controller (PLC)** executes a cyclic scan (read inputs, execute logic, write outputs). A standard PLC offers no guaranteed behavior under internal faults, so it cannot be the sole means of performing a safety function. A **safety PLC** is a certified controller with redundant processing, self-diagnostics, and a restricted programming environment, so it can execute safety functions up to a stated PL or SIL. The standards in this topic decide what a safety function must achieve (ISO 12100) and how to prove that the sensor, logic, and actuator chain achieves it (ISO 13849-1 or IEC 62061).

**Key Points**

- ISO 12100 answers "what must be protected and how much risk reduction is needed". ISO 13849-1 and IEC 62061 answer "how reliable must the control function be and how do we demonstrate it".
- ISO 13849-1 and IEC 62061 are alternatives for the same job on most machines. Both are widely accepted, and the choice depends on technology, customer requirements, tool support, and Type C standards.
- Both use the same underlying quantity, the **average probability of a dangerous failure per hour**, written $PFH_D$ in IEC 62061 and $PFH_d$ in ISO 13849-1. The bands for PL e and SIL 3, PL d and SIL 2, and PL c and SIL 1 coincide numerically.
- Edition matters. Several of these standards were revised recently, so always confirm the edition cited by your regulator, customer, or Type C standard.
- This material is a technical reference. It is not legal advice, and compliance depends on the jurisdiction and the competent judgment of a qualified safety professional.

### The Standards Hierarchy: Type A, B, and C

European and international machinery standards are organized in three tiers, which the harmonized standards framework uses to prioritize requirements.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 470" width="880" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="880" height="470" fill="#f8fafc" />
<text x="440" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Machinery Safety Standards Hierarchy (svg_diagram)</text>
<line x1="50" y1="440" x2="50" y2="60" stroke="#334155" stroke-width="2" marker-end="url(#ms-arrow)" />
<text x="24" y="250" text-anchor="middle" font-size="12" fill="#334155" transform="rotate(-90 24 250)">Increasing machine specificity and precedence</text>
<rect x="90" y="330" width="760" height="110" rx="8" fill="#fef3c7" stroke="#d97706" />
<text x="470" y="355" text-anchor="middle" font-weight="bold" fill="#0f172a">Type A: Basic Safety Standards</text>
<text x="470" y="380" text-anchor="middle" fill="#0f172a">ISO 12100 (terminology, principles, risk assessment, risk reduction)</text>
<text x="470" y="405" text-anchor="middle" font-size="12" fill="#334155">Applies to all machinery. Supported by ISO/TR 14121-2 for assessment methods.</text>
<rect x="90" y="185" width="370" height="130" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="275" y="210" text-anchor="middle" font-weight="bold" fill="#0f172a">Type B1: Safety Aspects</text>
<text x="275" y="235" text-anchor="middle" fill="#0f172a">ISO 13849-1 and ISO 13849-2</text>
<text x="275" y="255" text-anchor="middle" fill="#0f172a">IEC 62061</text>
<text x="275" y="275" text-anchor="middle" fill="#0f172a">ISO 13855, ISO 13857, ISO 14118</text>
<text x="275" y="298" text-anchor="middle" font-size="12" fill="#334155">Noise, safety distances, control reliability, and so on</text>
<rect x="480" y="185" width="370" height="130" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="665" y="210" text-anchor="middle" font-weight="bold" fill="#0f172a">Type B2: Safeguards</text>
<text x="665" y="235" text-anchor="middle" fill="#0f172a">ISO 14119 (interlocks), ISO 14120 (guards)</text>
<text x="665" y="255" text-anchor="middle" fill="#0f172a">ISO 13850 (emergency stop)</text>
<text x="665" y="275" text-anchor="middle" fill="#0f172a">IEC 61496 (light curtains, scanners)</text>
<text x="665" y="298" text-anchor="middle" font-size="12" fill="#334155">Two-hand controls, mats, enabling devices</text>
<rect x="90" y="55" width="760" height="115" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="470" y="80" text-anchor="middle" font-weight="bold" fill="#0f172a">Type C: Machine-Specific Standards</text>
<text x="470" y="105" text-anchor="middle" fill="#0f172a">Robots (ISO 10218), presses, packaging, machine tools, and so on</text>
<text x="470" y="130" text-anchor="middle" font-size="12" fill="#334155">Prescribe machine-specific PLr values, categories, distances, and tests.</text>
<text x="470" y="150" text-anchor="middle" font-size="12" fill="#334155">Where a Type C standard deviates from A or B, the Type C requirement takes precedence.</text>
</svg>

| Type | Scope | Examples | Typical Use |
| --- | --- | --- | --- |
| A | Fundamental concepts valid for all machinery | ISO 12100 | Defines the risk assessment method and vocabulary |
| B1 | A particular safety aspect | ISO 13849-1, IEC 62061, ISO 13855, ISO 13857 | Design of safety functions, distances |
| B2 | A particular safeguard | ISO 14119, ISO 13850, ISO 14120, IEC 61496 | Selection and application of interlocks, guards, E-stops, sensors |
| C | A specific machine or machine family | ISO 10218-1/-2 (robots), ISO 11161 (integrated manufacturing systems), and many regional or international machine-specific standards | Prescribes machine-specific requirements |

**Key Points**

- Always search for a **Type C standard** first. It may prescribe the required PL or category directly, which replaces an individual estimate.
- Conformity to a harmonized standard (in the EU) gives a **presumption of conformity** with the corresponding legal requirements, but only for the aspects the standard covers and only for the edition cited in the official list.

### Regulatory Context

| Region | Legal Framework | Role of the Standards |
| --- | --- | --- |
| European Union | Machinery Directive 2006/42/EC, replaced by Regulation (EU) 2023/1230, which applies from 20 January 2027 | Harmonized EN versions (for example EN ISO 12100, EN ISO 13849-1, EN 62061) give presumption of conformity with the essential health and safety requirements. Verify the current list of cited editions and the transition arrangements. |
| United States | OSHA 29 CFR 1910 (machine guarding, lockout/tagout) and the General Duty Clause | OSHA rules are largely prescriptive. Consensus standards such as ANSI B11.0 (risk assessment) and ANSI B11.26 (functional safety) provide the structured methods, and NFPA 79 addresses machine electrical equipment. These documents commonly reference ISO 13849-1 and IEC 62061. |
| United Kingdom | Supply of Machinery (Safety) Regulations 2008 | Designated standards are broadly aligned with the EN versions. Verify current designations. |
| Australia and others | National work health and safety law | Many countries adopt the ISO/IEC standards nationally (for example the AS 4024 series) or reference them in guidance. |

The EU Regulation 2023/1230 adds explicit expectations on software, protection against corruption of safety functions, and machinery with self-evolving behavior. These expectations make the interaction between functional safety and cybersecurity a design topic, not just an IT topic. Verify the details and applicable harmonized standards for your product.

### ISO 12100: Risk Assessment and Risk Reduction

#### Purpose and Position

**ISO 12100:2010**, *Safety of machinery: General principles for design: Risk assessment and risk reduction*, supersedes the earlier ISO 12100-1, ISO 12100-2, and ISO 14121-1. It does not specify numeric reliability targets. It defines the **process** that produces them. ISO/TR 14121-2 gives practical examples of assessment methods.

#### Core Concepts

| Term | Meaning |
| --- | --- |
| Hazard | Potential source of harm |
| Hazardous situation | Circumstance where a person is exposed to at least one hazard |
| Hazardous event | Event that can cause harm in a hazardous situation |
| Risk | Combination of severity of harm and probability of its occurrence |
| Residual risk | Risk remaining after protective measures |
| Intended use / reasonably foreseeable misuse | Use as specified by the supplier, and predictable human behavior that deviates from it (for example, defeating an interlock) |
| Protective measure | Means of reducing risk (design, safeguarding, information for use) |
| Safety function | Function whose failure can immediately increase risk |

Probability of harm is composed of exposure, occurrence of the hazardous event, and the possibility of avoiding or limiting harm:

$$R = f(S, P), \qquad P = f(E, O, A)$$

#### The Iterative Process

```mermaid
flowchart TD
    A["Determine limits of the machine (use, space, time, other)"] --> B["Identify hazards for every task and life-cycle phase"]
    B --> C["Estimate risk"]
    C --> D["Evaluate risk"]
    D --> E{"Risk adequately reduced?"}
    E -- "Yes" --> F["Document residual risk and finish"]
    E -- "No" --> G["Step 1: Inherently safe design"]
    G --> H["Step 2: Safeguarding and complementary measures"]
    H --> I["Step 3: Information for use"]
    I --> J{"New hazards created?"}
    J -- "Yes" --> B
    J -- "No" --> C
```

#### The Three-Step Method

| Step | Measure | PLC-Related Examples |
| --- | --- | --- |
| 1. Inherently safe design | Eliminate the hazard or reduce severity at the source | Lower force and speed, remove pinch points, eliminate the need for access |
| 2. Safeguarding and complementary protective measures | Keep persons from the hazard or stop it when approached | Interlocked guards, light curtains, safety PLC functions, safe torque off, emergency stop, means of isolation |
| 3. Information for use | Inform and instruct about residual risk | Warnings, manuals, training, lockout/tagout procedures, personal protective equipment |

Lower steps do not replace higher ones. Warnings and training alone are the least reliable measures.

#### Output Relevant to the PLC

For each safeguarding measure that depends on the control system, ISO 12100 leads to a **safety function** with a **required level of risk reduction**. That requirement is then expressed as a **Required Performance Level (PLr)** for ISO 13849-1 or a **target SIL** for IEC 62061.

**Key Points**

- Assess **all life-cycle phases and tasks** (setup, changeover, cleaning, jam clearing, maintenance), because many injuries occur outside normal production.
- Treat the **control system and its software** as a hazard source: unexpected start-up, failure to stop, and mode-selection errors are typical hazards.
- Apply the assessment iteratively: every protective measure can introduce new hazards or change the risk.

### ISO 13849: Safety-Related Parts of Control Systems

#### Structure

| Part | Title Focus | Content |
| --- | --- | --- |
| ISO 13849-1 (4th edition, 2023) | General principles for design | Safety functions, categories, PL, reliability parameters, software, fault consideration. An informative risk graph is included for determining PLr. |
| ISO 13849-2 (2012) | Validation | Validation principles, fault lists and fault exclusions for mechanical, pneumatic, hydraulic, and electrical components, validation plan and records |

The 2023 edition reorganized and clarified several requirements (for example software, systematic failure measures, and security-related notes) compared with the 2015 edition [Unverified: confirm the detailed change list in the edition's foreword before relying on a specific change].

#### Technology Scope

ISO 13849-1 is technology-neutral. It applies to electrical, electronic, programmable electronic, pneumatic, hydraulic, and mechanical safety-related parts. This makes it the common choice where a safety function includes fluid-power valves or mechanical elements.

#### Safety Functions and SRP/CS

A **Safety-Related Part of a Control System (SRP/CS)** performs a safety function. A typical safety function is a chain of input, logic, and output:

| Block | Examples |
| --- | --- |
| Input (I) | Interlock switch, light curtain, E-stop button, safety scanner |
| Logic (L) | Safety relay, safety PLC, safety drive logic |
| Output (O) | Contactors, safety valves, drive Safe Torque Off (STO) |

Each block, together with the interconnections, contributes to the achieved PL.

#### Performance Levels

| PL | $PFH_d$ Range (1/h) | Comparable SIL (IEC 62061 / IEC 61508) |
| --- | --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ | None |
| b | $\ge 3 \times 10^{-6}$ to $< 10^{-5}$ | None (lies in the upper part of the SIL 1 range) |
| c | $\ge 10^{-6}$ to $< 3 \times 10^{-6}$ | SIL 1 |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ | SIL 2 |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ | SIL 3 |

The **achieved PL** of each safety function must be **greater than or equal to** the PLr.

#### Required PL (Risk Graph)

The informative risk graph uses three parameters:

| Parameter | Values |
| --- | --- |
| Severity of injury (S) | S1 slight (normally reversible), S2 serious (normally irreversible, including death) |
| Frequency and/or duration of exposure (F) | F1 seldom to less often and/or short, F2 frequent to continuous and/or long |
| Possibility of avoiding the hazard (P) | P1 possible under specific conditions, P2 scarcely possible |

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

A Type C standard may fix the PLr directly. Where it does, use its value.

#### Categories

| Category | Principle | Fault Behavior | Typical Maximum PL |
| --- | --- | --- | --- |
| B | Basic safety principles, components withstand expected influences | A fault can cause loss of the safety function | b |
| 1 | Well-tried components and well-tried safety principles, single channel | Loss of function possible, made unlikely by high reliability (MTTFd high) | c |
| 2 | Single channel with periodic automatic test | A fault between tests can cause loss of function. The test detects it. | d |
| 3 | Single-fault tolerant (commonly dual channel) | A single fault does not cause loss of function. Detection where reasonably practicable. Accumulation of undetected faults can cause loss. | d |
| 4 | Single-fault tolerant with high diagnostics | Single fault detected at or before the next demand. Accumulation of faults considered. | e |

For Category 2, the test rate should be at least 100 times the demand rate on the safety function:

$$f_{test} \ge 100 \times f_{demand}$$

PL e normally requires Category 4. Confirm the maximum PL reachable for a given architecture against the standard's tables or a calculation tool.

#### Parameters That Determine Achieved PL

| Parameter | Description |
| --- | --- |
| Category (structure) | Architecture and fault-handling behavior |
| $MTTF_d$ | Mean time to dangerous failure per channel: low (3 to less than 10 years), medium (10 to less than 30 years), high (30 to 100 years). Per-channel values above 100 years are capped at 100. |
| $DC_{avg}$ | Average diagnostic coverage: none (less than 60 percent), low (60 to less than 90), medium (90 to less than 99), high (99 or more) |
| CCF | Common cause failure measures, scored on a list of measures out of 100 points. At least 65 points are required for Categories 2, 3, and 4. |
| Systematic failure measures | Design practices that avoid and control systematic faults |
| Software | Safety-related embedded software (SRESW) and application software (SRASW) requirements |
| Mission time | The default mission time $T_M$ is 20 years, after which components are replaced or the function is reassessed |

#### Quantification Formulas

For $MTTF_d$ of a channel with components in series:

$$MTTF_d = \frac{1}{\sum_i \frac{1}{MTTF_{d,i}}}$$

For wear-dependent components, $MTTF_d$ comes from the $B_{10d}$ value, the number of cycles until 10 percent of components fail dangerously:

$$n_{op} = \frac{d_{op} \times h_{op} \times 3600}{t_{cycle}}, \qquad MTTF_d = \frac{B_{10d}}{0.1 \times n_{op}}$$

For two redundant channels with different $MTTF_d$ values:

$$MTTF_d = \frac{2}{3}\left[MTTF_{dC1} + MTTF_{dC2} - \frac{1}{\frac{1}{MTTF_{dC1}} + \frac{1}{MTTF_{dC2}}}\right]$$

For series combinations of independently assessed subsystems, ISO 13849-1 provides a simplified table based on the lowest PL and the number of subsystems at that PL. When subsystem $PFH_d$ values are available, summing them is more direct:

$$PFH_{d,SF} = \sum_i PFH_{d,i}$$

**Example**

A contactor has $B_{10d} = 1{,}000{,}000$ cycles. The machine runs 220 days per year, 16 hours per day, with one cycle every 120 s:

$$n_{op} = \frac{220 \times 16 \times 3600}{120} = 105{,}600 \text{ cycles/year}, \qquad MTTF_d = \frac{1{,}000{,}000}{0.1 \times 105{,}600} \approx 94.7 \text{ years}$$

**Output**

```text
n_op = 105,600 cycles/year; MTTFd = 94.7 years (High class)
```

#### Software Requirements

ISO 13849-1 distinguishes:

| Software Type | Description |
| --- | --- |
| SRESW | Safety-related embedded software supplied with certified components (firmware, function libraries) |
| SRASW | Safety-related application software written by the machine builder |

For SRASW, the standard favors **limited variability languages (LVL)**, such as function block diagram or ladder, using validated, certified function blocks. Core practices include a documented specification, a structured design (V-model), modular code, code review, simulation or test of all safety paths, protection of the safety program against unauthorized change, and version control. Requirements become stricter as PL increases.

#### Fault Consideration and Fault Exclusion

ISO 13849-2 lists the faults to consider for each technology and the conditions under which a fault can be **excluded** (for example, certain mechanical failures of correctly dimensioned, well-tried components). A fault exclusion must be justified, documented, and consistent with the environment and maintenance. Excluding faults for convenience undermines the claimed PL.

### IEC 62061: Functional Safety of Safety-Related Control Systems

#### Position and Scope

**IEC 62061** is the machinery-sector implementation of the generic **IEC 61508** functional safety framework. The current edition is the second edition (2021). It replaced the 2005 edition and its amendments, and it should be checked for any later amendment. The 2021 edition widened the applicability compared with the 2005 edition and moved the risk-estimation method to ISO 12100 and its technical report, so older SIL allocation tables are no longer the normative route [verify the details against the edition you apply].

IEC 62061 is aimed at electrical, electronic, and programmable electronic safety-related control systems. Non-electrical subsystems (for example, a pneumatic valve) are commonly treated with ISO 13849-1 and then integrated, using their $PFH_d$ values.

#### Key Concepts

| Term | Meaning |
| --- | --- |
| Safety-related control function (SRCF) | A control function with a specified integrity level that maintains the safe condition or prevents an increase in risk |
| Safety-related control system | The system (sensors, logic solvers, actuators, communication) that implements one or more SRCFs |
| Subsystem | A part of the architecture with its own failure characteristics (for example, a pair of interlock switches, or a safety PLC) |
| Subsystem element | The smallest part of a subsystem considered in the calculation |
| SIL | Safety Integrity Level, 1 to 3 for machinery |
| SIL claim limit (SIL CL) | The maximum SIL a subsystem can support based on architectural constraints and systematic capability |
| HFT | Hardware fault tolerance: the number of faults a subsystem tolerates without losing its function |
| SFF | Safe failure fraction |
| SC | Systematic capability: confidence that systematic faults are avoided and controlled to the SIL |
| $PFH_D$ | Average probability of a dangerous failure per hour (high-demand or continuous mode) |
| $\beta$ | Common cause failure factor |

#### SIL Targets

| SIL | $PFH_D$ Range (1/h) |
| --- | --- |
| 3 | $\ge 10^{-8}$ to $< 10^{-7}$ |
| 2 | $\ge 10^{-7}$ to $< 10^{-6}$ |
| 1 | $\ge 10^{-6}$ to $< 10^{-5}$ |

SIL 4 exists in IEC 61508 but is not used for machinery.

#### Lifecycle Approach

IEC 62061 requires a managed lifecycle, which is more procedurally explicit than ISO 13849-1:

```mermaid
flowchart TD
    A["Functional safety planning and management"] --> B["Safety requirements specification per SRCF"]
    B --> C["Architecture and subsystem design"]
    C --> D["Hardware design: PFH, HFT, SFF, CCF"]
    C --> E["Software design: V-model, modules, libraries"]
    D --> F["Verification: analysis and review"]
    E --> G["Code review, module test, integration test"]
    G --> F
    F --> H["Validation: functional and fault-injection tests"]
    H --> I["Documentation and release"]
    I --> J["Operation, maintenance, proof tests"]
    J --> K{"Modification needed?"}
    K -- "Yes" --> B
    K -- "No" --> J
```

Typical lifecycle outputs include a **functional safety plan**, a **safety requirements specification** for each SRCF, subsystem design records, software documentation, verification and validation records, and a modification procedure.

#### Basic Subsystem Architectures

IEC 62061 builds subsystems from basic architectures:

| Architecture | Structure | HFT | Diagnostics |
| --- | --- | --- | --- |
| A | Single channel (1oo1) | 0 | None |
| B | Dual channel (1oo2) | 1 | None |
| C | Single channel with diagnostic function | 0 | Yes |
| D | Dual channel with diagnostic function | 1 | Yes |

Simplified $PFH_D$ expressions for these architectures (forms from the 2005 edition, shown for understanding; confirm against the edition applied) are:

$$\text{A: } PFH_D = \lambda_{D}$$



$$\text{B: } PFH_D = (1-\beta)^2\,\lambda_{De}^2\,T_1 + \beta\,\lambda_{De}$$



$$\text{C: } PFH_D \approx (1-DC)\,\lambda_{D}$$



$$\text{D: } PFH_D = (1-\beta)^2\left[\lambda_{De}^2\,DC\,T_2 + \lambda_{De}^2\,(1-DC)\,T_1\right] + \beta\,\lambda_{De}$$

where $\lambda_{D}$ and $\lambda_{De}$ are the dangerous failure rates of a channel, $T_1$ is the proof-test interval or lifetime, $T_2$ is the diagnostic test interval, $DC$ is the diagnostic coverage, and $\beta$ is the common cause factor. The 2021 edition aligns its formulas more closely with IEC 61508-6 [verify].

Typical $\beta$ values from the common cause scoring used in IEC 62061 (2005 edition) are about 2 percent for a high score (above 65), 5 percent for 35 to 65, 10 percent for 25 to 35, and 20 percent for below 25 [verify against the edition applied].

#### Failure Rate Conversion

Diagnostic coverage and safe failure fraction:

$$DC = \frac{\lambda_{DD}}{\lambda_{D}}, \qquad SFF = \frac{\sum \lambda_S + \sum \lambda_{DD}}{\sum \lambda_S + \sum \lambda_{D}}$$

For electromechanical components characterized by $B_{10d}$ and switching rate $C$ in cycles per hour:

$$\lambda_D = \frac{0.1 \times C}{B_{10d}}$$

#### Architectural Constraints (HFT and SFF)

IEC 62061 limits the SIL a subsystem can claim based on HFT and SFF (route 1H of IEC 61508, for complex "Type B" elements):

| SFF | HFT 0 | HFT 1 | HFT 2 |
| --- | --- | --- | --- |
| Less than 60% | Not allowed | SIL 1 | SIL 2 |
| 60% to less than 90% | SIL 1 | SIL 2 | SIL 3 |
| 90% to less than 99% | SIL 2 | SIL 3 | SIL 3 |
| 99% or more | SIL 3 | SIL 3 | SIL 3 |

The IEC 61508 table also lists SIL 4 in some cells, which is capped at SIL 3 here because machinery uses SIL 1 to 3. Simpler "Type A" elements have more lenient constraints. The achieved SIL of a function is the **lowest** of the SIL limits from the $PFH_D$ calculation, the architectural constraints, and the systematic capability of every subsystem.

#### Subsystem Combination

For an SRCF with subsystems in series (including the communication link when a safety bus is used):

$$PFH_{D,SRCF} = \sum_i PFH_{D,i}$$

Certified safety fieldbus profiles (for example those defined under IEC 61784-3) typically budget only a small fraction, commonly about 1 percent, of the SIL limit for the communication path under the **black channel** principle [verify per profile and vendor documentation].

#### Software

IEC 62061 requires safety-related application software (SRASW) to follow a V-model lifecycle, with specification, architecture, module design, coding standards, module and integration testing, and validation. As in ISO 13849-1, the practical approach is to use limited variability languages with certified library blocks, avoid unnecessary complexity, protect the program against unauthorized change, and record versions and checksums.

### ISO 13849-1 Versus IEC 62061

| Aspect | ISO 13849-1 | IEC 62061 |
| --- | --- | --- |
| Level metric | PL a to e | SIL 1 to 3 |
| Technology | Electrical, electronic, programmable, pneumatic, hydraulic, mechanical | Electrical, electronic, programmable electronic (non-electrical subsystems integrated via their $PFH$ values) |
| Architecture concept | Categories B, 1, 2, 3, 4 | Basic subsystem architectures A to D with HFT and SFF |
| Main inputs | Category, $MTTF_d$, $DC_{avg}$, CCF, mission time | $\lambda_D$ values, $DC$, $\beta$, $T_1$, $T_2$, HFT, SFF, SC |
| Calculation approach | Simplified tables and bar chart, or $PFH_d$ formulas | Explicit $PFH_D$ formulas per subsystem, summed |
| Lifecycle formality | Moderate (specification, design, validation) | Higher, with a functional safety plan and explicit management |
| Validation companion | ISO 13849-2 | Verification and validation clauses within the standard |
| Typical tools | SISTEMA (free, IFA), vendor calculators | Vendor safety calculators and spreadsheets |
| Typical user base | Machine builders with mixed technologies, machine tools, packaging | Complex programmable safety systems, integrators with IEC 61508 experience |

The two standards may be mixed on one machine. A safety function can use an ISO 13849-1 evaluated sensor subsystem, a SIL-rated safety PLC, and a drive with a safe stop function, with their $PFH$ values summed. When combining, check that each element's data are valid for the assumed mission time, demand rate, and environment.

#### PL and SIL Ranges on One Scale

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 330" width="880" height="330" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="880" height="330" fill="#f8fafc" />
<text x="440" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">PL and SIL Bands on a Logarithmic PFH Axis (svg_diagram)</text>

<text x="30" y="125" font-weight="bold" fill="`#0f172a`">PL</text>

<text x="30" y="205" font-weight="bold" fill="`#0f172a`">SIL</text>

<rect x="224" y="100" width="144" height="50" fill="#bbf7d0" stroke="#16a34a" />
<text x="296" y="130" text-anchor="middle" fill="#0f172a">PL e</text>
<rect x="368" y="100" width="144" height="50" fill="#bfdbfe" stroke="#2563eb" />
<text x="440" y="130" text-anchor="middle" fill="#0f172a">PL d</text>
<rect x="512" y="100" width="69" height="50" fill="#fef08a" stroke="#ca8a04" />
<text x="546" y="130" text-anchor="middle" fill="#0f172a">PL c</text>
<rect x="581" y="100" width="75" height="50" fill="#fed7aa" stroke="#ea580c" />
<text x="618" y="130" text-anchor="middle" fill="#0f172a">PL b</text>
<rect x="656" y="100" width="144" height="50" fill="#fecaca" stroke="#dc2626" />
<text x="728" y="130" text-anchor="middle" fill="#0f172a">PL a</text>
<rect x="224" y="180" width="144" height="50" fill="#bbf7d0" stroke="#16a34a" />
<text x="296" y="210" text-anchor="middle" fill="#0f172a">SIL 3</text>
<rect x="368" y="180" width="144" height="50" fill="#bfdbfe" stroke="#2563eb" />
<text x="440" y="210" text-anchor="middle" fill="#0f172a">SIL 2</text>
<rect x="512" y="180" width="144" height="50" fill="#fef08a" stroke="#ca8a04" />
<text x="584" y="210" text-anchor="middle" fill="#0f172a">SIL 1</text>
<line x1="80" y1="255" x2="800" y2="255" stroke="#334155" stroke-width="2" />
<line x1="80" y1="250" x2="80" y2="260" stroke="#334155" stroke-width="2" />
<line x1="224" y1="250" x2="224" y2="260" stroke="#334155" stroke-width="2" />
<line x1="368" y1="250" x2="368" y2="260" stroke="#334155" stroke-width="2" />
<line x1="512" y1="250" x2="512" y2="260" stroke="#334155" stroke-width="2" />
<line x1="656" y1="250" x2="656" y2="260" stroke="#334155" stroke-width="2" />
<line x1="800" y1="250" x2="800" y2="260" stroke="#334155" stroke-width="2" />
<text x="80" y="278" text-anchor="middle" fill="#0f172a">1E-9</text>
<text x="224" y="278" text-anchor="middle" fill="#0f172a">1E-8</text>
<text x="368" y="278" text-anchor="middle" fill="#0f172a">1E-7</text>
<text x="512" y="278" text-anchor="middle" fill="#0f172a">1E-6</text>
<text x="656" y="278" text-anchor="middle" fill="#0f172a">1E-5</text>
<text x="800" y="278" text-anchor="middle" fill="#0f172a">1E-4</text>
<text x="440" y="302" text-anchor="middle" font-size="12" fill="#334155">PFH per hour (lower is more reliable). PL c and PL b split the range between 1E-6 and 1E-5 at 3E-6.</text>
<text x="152" y="130" text-anchor="middle" font-size="11" fill="#475569">below PL e</text>
<text x="152" y="210" text-anchor="middle" font-size="11" fill="#475569">below SIL 3</text>
</svg>

### Choosing Between the Standards

| Situation | Practical Guidance |
| --- | --- |
| A Type C standard or customer specification names one | Follow it |
| Safety function includes hydraulic or pneumatic elements | ISO 13849-1 is the more natural framework |
| Mostly certified safety PLC, safety drives, and safety bus | Either works. Use the standard that your component data and calculation tool support. |
| Programmable electronics with complex diagnostics and a formal lifecycle culture | IEC 62061 matches IEC 61508 practices |
| Supplier data is given only in PL and categories | Use ISO 13849-1, or convert via $PFH_d$ |
| Supplier data is given only in SIL, HFT, SFF, and $PFH$ | Use IEC 62061, or convert via $PFH$ |
| Regulator or notified body preference | Check expectations early |

Whichever is chosen, apply it **consistently within one safety function**, document the choice, and record the edition.

### From Standards to a Validated PLC Safety Function

```mermaid
flowchart TD
    A["ISO 12100: limits, hazards, risk estimation"] --> B{"Type C standard available?"}
    B -- "Yes" --> C["Take required PL, category, and distances from Type C"]
    B -- "No" --> D["Derive PLr or target SIL per safety function"]
    C --> E{"Select design standard"}
    D --> E
    E -- "ISO 13849-1" --> F["Choose category, MTTFd, DCavg, CCF, software measures"]
    E -- "IEC 62061" --> G["Choose subsystems, lambda_D, DC, beta, HFT, SFF, SC"]
    F --> H["Calculate achieved PL"]
    G --> I["Calculate PFH and check constraints"]
    H --> J{"Achieved meets required?"}
    I --> J
    J -- "No" --> K["Improve architecture, components, diagnostics"]
    K --> E
    J -- "Yes" --> L["Develop safety software (V-model)"]
    L --> M["Verify and validate, including fault injection"]
    M --> N["Compile documentation and conformity evidence"]
    N --> O["Maintain under change control"]
```

**Key Points**

- Each safety function needs a written **specification**: trigger, safe state, response time, required PL or SIL, reset and restart behavior, fault reaction, and operating modes in which it is active.
- The **stopping time** of the machine must be measured and fed into the safety distance calculation (ISO 13855), since a high PL cannot compensate for a hazard reached before motion stops.
- Treat **muting, bypass, and mode selection** as safety functions in their own right.

### Worked Example: Guard Door Interlock

**Situation:** A guard door protects a crushing hazard. The risk assessment (ISO 12100) concludes that a safety function is needed with $PLr = d$ (equivalently, a target of SIL 2). The function uses a dual-channel architecture.

| Block | Implementation | Source of Data |
| --- | --- | --- |
| Input | Two coded non-contact safety switches, dual channel | Manufacturer data (illustrative $PFH = 4.0 \times 10^{-8}$ per hour) |
| Logic | Certified safety PLC | Manufacturer data (illustrative $PFH = 1.0 \times 10^{-8}$ per hour) |
| Output | Two redundant contactors with force-guided feedback contacts monitored by the safety PLC | Calculated below |

The values for the input and logic blocks are illustrative placeholders. Always use the data sheets of the actual components.

**Output subsystem parameters (Architecture D style)**

- Contactor $B_{10d} = 1{,}000{,}000$ cycles, switching once every 120 s, so $C = 30$ cycles per hour
- $\lambda_{De} = \dfrac{0.1 \times 30}{1{,}000{,}000} = 3.0 \times 10^{-6}$ per hour per channel
- $\beta = 0.02$, $DC = 0.99$ (feedback monitoring every cycle)
- $T_2 = 120\ s = 0.0333\ h$, $T_1 = 20\ \text{years} = 175{,}200\ h$ (no proof test credited before the end of the mission time)

$$PFH_D = (1-0.02)^2\left[(3\times10^{-6})^2\times0.99\times0.0333 + (3\times10^{-6})^2\times0.01\times175{,}200\right] + 0.02\times3\times10^{-6}$$



$$PFH_D \approx 0.9604 \times 1.577 \times 10^{-8} + 6.0 \times 10^{-8} \approx 7.5 \times 10^{-8}$$

**Total**

$$PFH_{D,SF} = 4.0\times10^{-8} + 1.0\times10^{-8} + 7.5\times10^{-8} \approx 1.25\times10^{-7}\ \text{per hour}$$

**Output**

```text
Total PFH = 1.25E-7 per hour: inside the PL d band and the SIL 2 band.
```

**Interpretation**

| Check | Result |
| --- | --- |
| ISO 13849-1 route | The $PFH_d$ lies in the PL d band. The function must also satisfy the Category 3 structure, the $DC_{avg}$ and $MTTF_d$ classes, the CCF score of at least 65, and the software requirements. A Category 3 architecture with these parameters supports PL d. |
| IEC 62061 route | The $PFH_D$ lies in the SIL 2 band. HFT is 1 with a high SFF, so the architectural constraint does not limit the function below SIL 2 (confirm with real SFF values). Systematic capability and software requirements must also reach SIL 2. |
| Dominant term | The common cause term $\beta\lambda_{De}$ contributes $6.0 \times 10^{-8}$ of the output subsystem's $7.5 \times 10^{-8}$. Improving CCF measures (separation, diversity, environmental protection) lowers $PFH$ more than improving diagnostics further. |

### Example Implementation

#### PFH Calculator in Python

This sketch implements the $\lambda_D$ conversion from $B_{10d}$, the simplified architecture formulas given above, series summation, and PL and SIL band lookup. It is a teaching sketch, not a certified calculation tool. Use validated tools and manufacturer data for real projects, and verify the formulas against the standard editions you apply.

```python
OPERATING_HOURS_PER_YEAR = 220 * 16   # 3,520 h per year of operation
MISSION_TIME_H = 20 * 8760.0          # 20-year default mission time in hours


def lambda_d_from_b10d(b10d: float, cycles_per_hour: float) -> float:
    """Dangerous failure rate per hour from B10d and switching rate."""
    return 0.1 * cycles_per_hour / b10d


def pfh_arch_a(lambda_d: float) -> float:
    """Single channel, no diagnostics."""
    return lambda_d


def pfh_arch_b(lambda_de: float, beta: float, t1: float) -> float:
    """Dual channel, no diagnostics (simplified form)."""
    return (1 - beta) ** 2 * lambda_de ** 2 * t1 + beta * lambda_de


def pfh_arch_c(lambda_d: float, dc: float) -> float:
    """Single channel with diagnostic function (simplified)."""
    return (1 - dc) * lambda_d


def pfh_arch_d(lambda_de: float, beta: float, dc: float, t1: float, t2: float) -> float:
    """Dual channel with diagnostic function (simplified form)."""
    term = lambda_de ** 2 * dc * t2 + lambda_de ** 2 * (1 - dc) * t1
    return (1 - beta) ** 2 * term + beta * lambda_de


def pl_from_pfh(pfh: float) -> str:
    bands = [("e", 1e-8, 1e-7), ("d", 1e-7, 1e-6), ("c", 1e-6, 3e-6),
             ("b", 3e-6, 1e-5), ("a", 1e-5, 1e-4)]
    if pfh < 1e-8:
        return "e (below 1E-8, PL e is the maximum level)"
    for pl, low, high in bands:
        if low <= pfh < high:
            return pl
    return "none (PFH out of the PL a to e range)"


def sil_from_pfh(pfh: float) -> str:
    if pfh < 1e-8:
        return "3 (claim limited to SIL 3 for machinery)"
    if pfh < 1e-7:
        return "3"
    if pfh < 1e-6:
        return "2"
    if pfh < 1e-5:
        return "1"
    return "none"


if __name__ == "__main__":
    cycles_per_hour = 3600.0 / 120.0
    lam = lambda_d_from_b10d(1_000_000, cycles_per_hour)
    print(f"lambda_D per channel: {lam:.3e} 1/h")
    print(f"MTTFd: {(1.0 / lam) / OPERATING_HOURS_PER_YEAR:.1f} years "
          f"({OPERATING_HOURS_PER_YEAR:,} operating h/year)")

    pfh_out = pfh_arch_d(lam, beta=0.02, dc=0.99, t1=MISSION_TIME_H, t2=120.0 / 3600.0)
    pfh_in, pfh_logic = 4.0e-8, 1.0e-8   # illustrative manufacturer values
    total = pfh_in + pfh_logic + pfh_out

    print(f"Output subsystem PFH: {pfh_out:.3e} 1/h")
    print(f"Total PFH: {total:.3e} 1/h")
    print(f"PL band: {pl_from_pfh(total)}  SIL band: {sil_from_pfh(total)}")
```

**Output**

```text
lambda_D per channel: 3.000e-06 1/h
MTTFd: 94.7 years (3,520 operating h/year)
Output subsystem PFH: 7.514e-08 1/h
Total PFH: 1.251e-07 1/h
PL band: d  SIL band: 2
```

The band lookup only compares $PFH$ with a range. It does not check category, $MTTF_d$ classes, CCF scores, HFT, SFF, or systematic capability, all of which can lower the claimable level.

#### Safety Program Fragment (Structured Text, PLCopen Safety Style)

The fragment below shows the structure of a guard interlock safety function on a certified safety CPU. The function block names follow the PLCopen Safety convention. Exact libraries, parameter names, and diagnostic codes vary by vendor, so treat this as illustrative.

```iecst
(* Illustrative safety program. Runs on a certified safety CPU only. *)
PROGRAM SF01_GuardInterlock
VAR
    fbEStop   : SF_EmergencyStop;
    fbGuard   : SF_GuardMonitoring;
    fbEDM     : SF_EDM;
    bEnable   : BOOL;
END_VAR

(* Emergency stop with manual monitored reset *)
fbEStop(Activate := TRUE,
        S_EStopIn := S_EStop_Safe,
        S_StartReset := FALSE,
        S_AutoReset := FALSE,
        Reset := S_Reset_Button);

(* Two guard switches, discrepancy time monitored *)
fbGuard(Activate := TRUE,
        S_GuardSwitch1 := S_Guard_Ch1,
        S_GuardSwitch2 := S_Guard_Ch2,
        DiscrepancyTime := T#200ms,
        S_StartReset := FALSE,
        S_AutoReset := FALSE,
        Reset := S_Reset_Button);

bEnable := fbEStop.S_EStopOut AND fbGuard.S_GuardMonitoring;

(* External device monitoring of the two contactors via feedback contacts *)
fbEDM(Activate := TRUE,
      S_OutControl := bEnable,
      S_EDM1 := S_KM1_Feedback,
      S_EDM2 := S_KM2_Feedback,
      MonitoringTime := T#300ms,
      S_StartReset := FALSE,
      Reset := S_Reset_Button);

Q_KM1_Safe := fbEDM.S_EDM_Out;
Q_KM2_Safe := fbEDM.S_EDM_Out;

(* Diagnostic copies for the standard PLC and HMI (not part of the safety function) *)
Diag_GuardError := fbGuard.Error;
Diag_GuardCode  := fbGuard.DiagCode;
Diag_EDMError   := fbEDM.Error;
```

**Key Points**

- Only safety-rated inputs (the `S_` signals) feed the safety logic. Never wire a non-safe tag into a safety function.
- Diagnostics flow **out** to the standard PLC for display. The standard PLC does not alter the safety logic.
- Download, modification, and release of the safety program should follow a controlled procedure, with signature or checksum recorded in the validation documentation.

### Safety PLC and Communication Considerations

| Topic | Guidance |
| --- | --- |
| Certification | Use components certified to IEC 61508 and rated for the needed PL or SIL. Verify the certificate for the exact model, firmware, and software tool version. |
| Safety bus | Use a certified safety protocol (for example, one defined under IEC 61784-3) over a black channel. The communication $PFH$ contribution must be included in the budget. |
| Safety versus standard logic | Keep safety functions in the certified safety program. Cross-communication from safe to standard memory is for diagnostics only. |
| Access protection | Protect the safety program with credentials, and control download and online changes. |
| Parameters | Safety-related parameters (for example, safe speed limits in a drive) are part of the validated configuration and need documented verification. |
| Cybersecurity | Network access to safety controllers can undermine safety functions. IEC TR 63074 addresses security aspects relevant to functional safety, and IEC 62443 addresses industrial security more broadly. |

### Verification, Validation, and Documentation

| Activity | What to Show |
| --- | --- |
| Specification | Safety requirements for each function with required PL or SIL |
| Design verification | Architecture review, component data, $PFH$ or PL calculation, CCF scoring, fault exclusions with justification |
| Software verification | Code review, module and integration tests, version and checksum records |
| Validation | Functional tests of every trigger and safe state, fault-injection tests (disconnect a channel, create a discrepancy, remove supply), response time measurement, power loss and restoration behavior |
| Technical file | Risk assessment, circuit diagrams, calculations, test records, user information, edition of each standard applied |
| Modification | Impact analysis and re-validation after any change to safety hardware, software, parameters, or stopping behavior |

Proof tests at defined intervals detect accumulated faults that diagnostics do not. The interval comes from the reliability calculation and manufacturer instructions.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Using a standard PLC for a safety function | No guaranteed safe behavior on faults | Use certified safety hardware and software |
| Assuming PL d equals SIL 2 in every respect | Overlooking category, CCF, HFT, SFF, or systematic capability | Use $PFH$ for the numeric comparison only. Check all other requirements of the chosen standard. |
| Using outdated editions or data | Non-compliance or invalid calculation | Confirm the cited edition and use current manufacturer data |
| Ignoring mission time and demand rate | Optimistic $B_{10d}$-based figures | Calculate $n_{op}$ for the real duty cycle |
| Overstating diagnostic coverage | Inflated PL or SIL | Justify DC from tables or tested diagnostics |
| Ignoring CCF | The $\beta\lambda$ term dominates real results | Score CCF measures honestly and apply separation and diversity |
| Unjustified fault exclusions | Invalid claim | Follow ISO 13849-2 exclusion criteria and document the basis |
| Skipping stopping-time measurement | Hazard reached before stop | Measure $T$, apply ISO 13855, use guard locking if needed |
| Mixing risk methods across assessors | Inconsistent PLr or SIL targets | Define scales and criteria first |
| Treating E-stop as the only safeguard | Unprotected routine access | Apply proper safeguarding as Step 2 of the three-step method |
| Changing the PLC program without re-validation | Silent loss of function | Enforce change control with re-validation triggers |
| Ignoring security | Safety functions can be manipulated through the network | Segment networks, restrict access, include security in the design review |

### Assessment Checklist

1. A Type C standard has been searched for and applied where one exists.
2. The ISO 12100 process (limits, hazards, estimation, evaluation, three-step reduction) is documented.
3. Each control-dependent protective measure is defined as a safety function with a PLr or target SIL.
4. The design standard and edition are chosen and recorded for each safety function.
5. Architecture, component data, diagnostics, CCF, and mission time support the claimed PL or SIL.
6. Stopping time and safety distance are measured and calculated.
7. Safety software follows a structured lifecycle, with review, test, access protection, and version control.
8. Validation includes fault injection and power loss behavior, with recorded results.
9. Residual risk and maintenance requirements are passed to the user.
10. Re-assessment triggers and an owner for change control are defined.

**Conclusion**

ISO 12100, ISO 13849, and IEC 62061 divide the work of machinery safety into three linked tasks. ISO 12100 defines the iterative process that identifies hazards and decides how much risk reduction each safeguard must deliver. ISO 13849-1 and IEC 62061 then express the required reliability of the control function as a PL or SIL and define how to design and calculate it from architecture, component failure data, diagnostics, common cause measures, and software practices, with ISO 13849-2 supporting validation. The two control standards are numerically compatible through $PFH$ but differ in method, scope, and lifecycle formality, so the right choice depends on technology, Type C requirements, and the data available. On PLC-controlled machines, the practical outcome is a specified, calculated, tested, and documented safety function implemented in certified safety hardware and software, then kept valid through disciplined change control.

**Next Steps**

- Pick one safety function (for example, a guard interlock) and derive its PLr or target SIL from a documented ISO 12100 assessment.
- Model the same function in both ISO 13849-1 and IEC 62061 terms using manufacturer data, and compare the results.
- Practice with a calculation tool such as SISTEMA, or a vendor safety calculator, and cross-check the result against a hand calculation.
- Write the safety requirements specification and validation plan for the function, including fault-injection tests.
- Check which editions of each standard your target market currently cites, including the EU transition to Regulation 2023/1230.

**Related Topics**

- Risk assessment methods and risk graphs (ISO/TR 14121-2)
- Safety PLC architecture, safe I/O, and safety fieldbus profiles (IEC 61784-3)
- Safeguarding devices: interlocks (ISO 14119), light curtains (IEC 61496), guards (ISO 14120)
- Safety distances and stopping time (ISO 13855, ISO 13857)
- Emergency stop and stop categories (ISO 13850, IEC 60204-1)
- Safe drive functions: Safe Torque Off and safely limited speed (IEC 61800-5-2)
- Prevention of unexpected start-up and lockout/tagout (ISO 14118)
- Safety software development: V-model, PLCopen Safety function blocks
- Robot and collaborative robot safety (ISO 10218, ISO/TS 15066)
- Functional safety and cybersecurity (IEC TR 63074, IEC 62443)
- EU Machinery Regulation 2023/1230, CE marking, and conformity assessment
- IEC 61508 and process-industry functional safety (IEC 61511)