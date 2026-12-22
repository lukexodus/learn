## Risk Assessment and Risk Reduction


### Definition and Scope

**Risk assessment** is the structured process of identifying hazards associated with a machine, estimating the risk each one presents, and evaluating whether that risk is acceptable. **Risk reduction** is the iterative application of protective measures until the risk is adequately reduced. Together they form the basis for every safety decision on a machine: which guards to fit, which safety functions the control system must perform, and how reliable those functions must be.

A **Programmable Logic Controller (PLC)** executes a cyclic scan (read inputs, execute logic, write outputs). A standard PLC is designed for productivity and has no guaranteed behavior under internal faults. A **safety PLC** is certified, with redundant processing and diagnostics, so that it can execute safety functions at a defined reliability level. The output of a risk assessment tells you which functions must be implemented in safety-rated hardware and software, and what performance each must achieve.

**Key Points**

- Risk assessment is **iterative**: each protective measure can introduce new hazards or change the risk, so the process repeats until the risk is adequately reduced.
- It covers **all life-cycle phases and tasks**: normal operation, setup, changeover, cleaning, jam clearing, troubleshooting, maintenance, and decommissioning. Many injuries occur during non-routine tasks.
- It is performed on **reasonably foreseeable misuse** as well as intended use.
- The result drives the **Required Performance Level (PLr)** or **Safety Integrity Level (SIL)** of each safety function the PLC implements.
- This material is a technical reference, not legal advice. Compliance depends on the applicable regulations, edition of each standard, and a competent safety professional's judgment.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Hazard | Potential source of harm (for example, a crushing pusher, a rotating shaft, stored energy) |
| Hazardous situation | Circumstance in which a person is exposed to at least one hazard |
| Hazardous event | Event that can cause harm in a hazardous situation (for example, an unexpected start-up while a hand is in the machine) |
| Harm | Physical injury or damage to health |
| Risk | Combination of the severity of harm and the probability of its occurrence |
| Residual risk | Risk remaining after protective measures have been applied |
| Intended use | Use of the machine in accordance with the information provided in the instructions |
| Reasonably foreseeable misuse | Use not intended by the designer but resulting from predictable human behavior (for example, defeating an interlock to save time) |
| Protective measure | Means of reducing risk: design, safeguarding, information, training |
| Safety function | Function of a machine whose failure can increase risk (for example, stop motion when a guard door opens) |
| SRP/CS | Safety-Related Part of a Control System: the portion of the control system (sensor, logic, actuator) that performs a safety function |
| PL / PLr | Performance Level (levels a to e) achieved by an SRP/CS, and the Required Performance Level determined by risk assessment (ISO 13849-1) |
| SIL | Safety Integrity Level (1 to 3 for machinery) per IEC 62061 and IEC 61508 |
| PFHd | Average probability of a dangerous failure per hour |
| Type A, B, C standards | Basic (A), generic (B), and machine-specific (C) safety standards. A Type C standard takes precedence over A and B for the machine it covers. |

### Standards Landscape

| Standard | Subject |
| --- | --- |
| ISO 12100:2010 | General principles for design: risk assessment and risk reduction (Type A) |
| ISO/TR 14121-2:2012 | Practical guidance and examples of risk assessment methods |
| ISO 13849-1 and ISO 13849-2 | Safety-related parts of control systems: design principles (-1) and validation (-2). The 2023 edition of -1 is the current one at the time of writing, and earlier editions differ in details. |
| IEC 62061 | Functional safety of safety-related control systems for machinery (SIL-based) |
| IEC 61508 | Generic functional safety of electrical/electronic/programmable electronic systems |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts |
| ISO 13857 | Safety distances to prevent hazard zones being reached by upper and lower limbs |
| ISO 14119 | Interlocking devices associated with guards |
| ISO 13850 | Emergency stop function |
| ISO 14118 | Prevention of unexpected start-up |
| IEC 60204-1 | Electrical equipment of machines |
| ISO 10218-1/-2 and ISO/TS 15066 | Industrial robots and collaborative robot safety. ISO 10218 was revised in 2025, so verify edition. |
| ANSI B11.0 | US general requirements and risk assessment for machines |
| ANSI/RIA R15.06 | US robot safety standard (verify the current adoption status) |
| NFPA 79 | US electrical standard for industrial machinery |
| OSHA 29 CFR 1910 Subpart O and 1910.147 | US machine guarding and lockout/tagout. OSHA requirements are largely prescriptive, and consensus standards such as ANSI B11.0 supply the structured risk assessment method. |
| EU Machinery Directive 2006/42/EC and Regulation (EU) 2023/1230 | EU essential health and safety requirements. The Regulation replaces the Directive and applies from 20 January 2027. Verify transition details for your product. |

### The Iterative Process

ISO 12100 defines the loop used by most machinery risk assessments.

```mermaid
flowchart TD
    A[Determine limits of the machine] --> B[Identify hazards]
    B --> C[Estimate risk]
    C --> D[Evaluate risk]
    D --> E{Risk adequately reduced?}
    E -- Yes --> F[Document residual risk and finish]
    E -- No --> G[Step 1: Inherently safe design]
    G --> H[Step 2: Safeguarding and complementary measures]
    H --> I[Step 3: Information for use]
    I --> J{New hazards created?}
    J -- Yes --> B
    J -- No --> C
```

### Step 1: Determine the Limits of the Machine

Before listing hazards, define the boundaries of the assessment.

| Limit | Questions to Answer |
| --- | --- |
| Use limits | Who operates it (skill, training, age, physical ability)? What is the intended use? What misuse is foreseeable? Which operating modes exist (automatic, manual, setup, maintenance)? |
| Space limits | Range of movement, space needed for people during operation and maintenance, operator-machine interface, power supply interfaces |
| Time limits | Expected life of the machine and its components, service intervals, proof-test intervals |
| Other limits | Environment (temperature, dust, washdown, explosive atmosphere), materials processed, cleanliness requirements, interaction with other machines |

Documenting these limits prevents scope gaps. For example, if the machine is cleaned with covers removed and axes powered, the limits must include that task.

### Step 2: Identify Hazards

Hazard identification should be **task-based**: for each task in each life-cycle phase, ask what could go wrong and how a person could be harmed.

#### Hazard Categories

| Category | Examples |
| --- | --- |
| Mechanical | Crushing, shearing, cutting, entanglement, drawing-in, impact, ejection of parts, stored spring energy |
| Electrical | Contact with live parts, arc flash, stored charge in drive capacitors |
| Thermal | Hot surfaces, steam, cryogenic fluids |
| Noise and vibration | Hearing damage, hand-arm vibration |
| Radiation | Laser, UV, X-ray |
| Materials and substances | Hazardous dust, fumes, coolants, biological agents |
| Ergonomic | Awkward posture, repetitive motion, poor visibility of controls |
| Pneumatic and hydraulic | High-pressure fluid injection, residual pressure, gravity-loaded cylinders |
| Control-system related | Unexpected start-up, failure to stop, loss of power or restoration, software error, communication loss, cyber manipulation |
| Environment | Slips and trips, fire, electromagnetic interference |

#### Techniques

- Task analysis walk-throughs with operators and maintenance technicians
- Review of incident, near-miss, and maintenance records
- What-if analysis, checklists, and Failure Modes and Effects Analysis (FMEA)
- Review of similar machines and Type C standards
- Hazard and Operability Study (HAZOP) for complex integrated systems [Inference: more common in process plants than in single-machine assessments]

**Key Points**

- Include a **multidisciplinary team**: design/controls engineer, operator, maintenance technician, safety professional, and where relevant the supplier.
- Record the hazard source, the task, the person exposed, and the hazardous event, not only the hazard name.
- Treat the **PLC and its software** as a hazard source: an incorrect program, a forced I/O point, or a download to a running machine can cause motion.

### Step 3: Estimate Risk

#### Risk Elements

Risk is a function of severity and probability:

$$R = f(S, P)$$

Probability of harm is itself composed of three factors:

$$P = f(E, O, A)$$

where $E$ is exposure of persons to the hazard (frequency and duration), $O$ is the probability of occurrence of the hazardous event, and $A$ is the technical and human possibility of avoiding or limiting the harm.

Additional factors to consider:

- Number of persons exposed
- Human factors: stress, fatigue, training, ergonomics
- Reliability of existing safety functions
- Ability to defeat or circumvent protective measures
- Ability to maintain the protective measure in service

#### Common Estimation Methods

| Method | Output | Typical Use |
| --- | --- | --- |
| Risk matrix | Qualitative level (low, medium, high) | General assessment, prioritization |
| Risk graph | Required PL (a to e) | Safety functions under ISO 13849-1 |
| Numerical scoring (for example, a class-based sum) | Required SIL or risk class | Safety functions under IEC 62061-style methods |
| Hazard rating schemes | Numeric hazard score | Prioritization, internal programs |
| Quantitative (rates and consequences) | Risk reduction factor, target failure rate | Complex or high-consequence systems |

Whichever method is used, define the **scales and acceptance criteria before the assessment** so results are repeatable across assessors.

#### Risk Matrix Example

An illustrative 4×4 scoring matrix, with $R = S \times P$ and organization-defined thresholds:

| Severity (S) | Description |
| --- | --- |
| 1 | Minor, first aid only |
| 2 | Moderate, reversible injury needing medical treatment |
| 3 | Serious, permanent injury (for example, loss of a finger) |
| 4 | Catastrophic, death or loss of limb/eye |

| Probability (P) | Description |
| --- | --- |
| 1 | Remote |
| 2 | Unlikely |
| 3 | Possible |
| 4 | Likely |

| Score $R$ | Risk Level | Typical Action |
| --- | --- | --- |
| 1 to 4 | Low | Acceptable if documented |
| 5 to 8 | Medium | Reduce where practicable |
| 9 to 12 | High | Reduce before operation |
| 13 to 16 | Extreme | Do not operate until reduced |

**Example**

A pinch point on a conveyor can cause permanent finger injury ($S=3$), and exposure during routine jam clearing is possible ($P=3$).

$$R = 3 \times 3 = 9$$

**Output**

```text
Initial risk score = 9 (High). After adding an interlocked guard, P is reduced to 1, so R = 3 (Low).
```

The thresholds are illustrative. Each organization must define its own scales and tolerance.

#### Risk Graph for Required Performance Level

ISO 13849-1 uses a risk graph with three parameters to determine the **Required Performance Level (PLr)** for a safety function.

| Parameter | Value | Meaning |
| --- | --- | --- |
| Severity of injury (S) | S1 | Slight, normally reversible injury |
|  | S2 | Serious, normally irreversible injury, including death |
| Frequency and/or duration of exposure (F) | F1 | Seldom to less often and/or short exposure time |
|  | F2 | Frequent to continuous and/or long exposure time |
| Possibility of avoiding the hazard or limiting harm (P) | P1 | Possible under specific conditions |
|  | P2 | Scarcely possible |

```mermaid
flowchart LR
    START["Start: estimate risk"] --> S{"Severity"}
    S -->|S1 slight| F1a{"Exposure"}
    S -->|S2 serious| F2a{"Exposure"}
    F1a -->|F1| P11{"Avoidance"}
    F1a -->|F2| P12{"Avoidance"}
    F2a -->|F1| P21{"Avoidance"}
    F2a -->|F2| P22{"Avoidance"}
    P11 -->|P1| a["PLr a"]
    P11 -->|P2| b1["PLr b"]
    P12 -->|P1| b2["PLr b"]
    P12 -->|P2| c1["PLr c"]
    P21 -->|P1| c2["PLr c"]
    P21 -->|P2| d1["PLr d"]
    P22 -->|P1| d2["PLr d"]
    P22 -->|P2| e["PLr e"]
```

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

The graph is a decision aid. Assessors commonly disagree on F and P ratings, so record the justification for each choice (for example, "access about 10 times per shift, therefore F2").

#### Class-Based Method for SIL (IEC 62061 Style)

A common semi-quantitative method sums scored parameters into a **class** and combines it with severity to allocate a SIL:

$$Cl = Fr + Pr + Av$$

where $Fr$ is frequency and duration of exposure (1 to 5), $Pr$ is probability of occurrence of the hazardous event (1 to 5), and $Av$ is probability of avoiding or limiting harm (1, 3, or 5). The resulting class ($3 \le Cl \le 15$) is combined with severity $Se$ (1 to 4) in a table to give a SIL, or to indicate that other measures are sufficient.

**Example**

With $Se=3$ (permanent injury), $Fr=4$, $Pr=3$, $Av=3$:

$$Cl = 4 + 3 + 3 = 10$$

**Output**

```text
Cl = 10. With Se = 3, the 2005-edition allocation table gives SIL 2.
```

The detailed allocation table and the way risk estimation is presented differ between editions of IEC 62061. The 2021 edition refers to the risk assessment process of ISO 12100 and does not rely on the same normative table, so verify against the edition you apply. Treat this example as illustrative.

#### Risk Reduction Factor Concept

For quantitative methods, the needed reduction can be expressed as:

$$RRF = \frac{R_{unmitigated}}{R_{tolerable}}$$

**Example**

An unmitigated harm rate of $10^{-2}$ per year against a tolerable rate of $10^{-5}$ per year:

$$RRF = \frac{10^{-2}}{10^{-5}} = 1000$$

This approach is more common in process-industry practice (IEC 61508/61511). Machinery work typically uses the semi-quantitative graphs described above.

### Step 4: Evaluate Risk

Risk evaluation compares the estimated risk with the tolerance criteria and decides whether protective measures are needed.

- **Adequate risk reduction** is achieved when all operating conditions and intervention procedures have been considered, hazards are eliminated or risks reduced to the lowest practicable level, new hazards are not introduced, users are informed of residual risks, protective measures are compatible with each other, and the working conditions of operators are not adversely affected.
- In EU practice the criterion is the **state of the art** and the essential safety requirements. In some other frameworks, the **ALARP** (As Low As Reasonably Practicable) principle is used. Both require the risk to be reduced as far as is practicable, not merely below a numerical threshold.
- Where a **Type C standard** exists for the machine, its requirements (including prescribed PLr values) normally take precedence over an individual estimate.

### Step 5: Risk Reduction

#### The Three-Step Method

ISO 12100 prescribes a priority order. A higher-priority measure should be used where practicable before relying on a lower one.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 430" width="860" height="430" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="860" height="430" fill="#f8fafc" />
<text x="430" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Three-Step Risk Reduction Method (svg_diagram)</text>
<line x1="60" y1="395" x2="60" y2="58" stroke="#334155" stroke-width="2" marker-end="url(#eff)" />
<text x="32" y="228" text-anchor="middle" font-size="12" fill="#334155" transform="rotate(-90 32 228)">Increasing effectiveness and reliability</text>
<rect x="100" y="55" width="720" height="100" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="460" y="82" text-anchor="middle" font-weight="bold" fill="#0f172a">Step 1: Inherently Safe Design</text>
<text x="460" y="106" text-anchor="middle" fill="#0f172a">Eliminate the hazard or reduce its severity at the source</text>
<text x="460" y="128" text-anchor="middle" font-size="12" fill="#334155">Remove pinch points, limit force and speed, reduce stored energy, avoid the task</text>
<rect x="100" y="170" width="720" height="100" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="460" y="197" text-anchor="middle" font-weight="bold" fill="#0f172a">Step 2: Safeguarding and Complementary Protective Measures</text>
<text x="460" y="221" text-anchor="middle" fill="#0f172a">Keep people away from the hazard or stop it when approached</text>
<text x="460" y="243" text-anchor="middle" font-size="12" fill="#334155">Fixed and interlocked guards, light curtains, safety PLC functions, emergency stop, lockout provisions</text>
<rect x="100" y="285" width="720" height="100" rx="8" fill="#fef3c7" stroke="#d97706" />
<text x="460" y="312" text-anchor="middle" font-weight="bold" fill="#0f172a">Step 3: Information for Use and Additional Measures</text>
<text x="460" y="336" text-anchor="middle" fill="#0f172a">Inform and instruct users about residual risk</text>
<text x="460" y="358" text-anchor="middle" font-size="12" fill="#334155">Warnings, signs, manuals, training, procedures, personal protective equipment</text>

<text x="430" y="418" text-anchor="middle" font-size="12" fill="`#334155`">Lower tiers do not replace the tiers above them, and no tier is skipped without justification.</text>

</svg>

| Step | Measure | Examples on PLC-Controlled Machines |
| --- | --- | --- |
| 1 | Inherently safe design | Reduce actuator force or speed so injury is unlikely; design out pinch points and shear gaps (see ISO 13854 and ISO 13857); automate the jam-prone task; use positive-mode mechanical design; reduce stored energy with vented valves and spring-applied brakes |
| 2 | Safeguards | Fixed guards; interlocked movable guards; interlocking with guard locking; electro-sensitive protective equipment (light curtains, laser scanners); two-hand controls; enabling devices; pressure-sensitive mats; safety-rated speed and position monitoring |
| 2 | Complementary measures | Emergency stop (not a primary safeguard), means for isolation and energy dissipation, prevention of unexpected start-up, rescue and release provisions |
| 3 | Information for use | Signage, markings, manuals, safe work procedures, training, lockout/tagout procedures, personal protective equipment (PPE) |

**Key Points**

- **Warnings and training alone are the weakest measures** and cannot substitute for design or guarding where those are practicable.
- **Emergency stop is a complementary measure.** It does not remove the need for safeguarding.
- A protective measure that is easily **defeated** or slows production unreasonably invites bypassing. Evaluate how likely defeat is and how it can be made difficult (for example, coded interlock switches per ISO 14119).
- Reduction in $S$ (severity) through design is usually more reliable than reduction in $P$ through safeguards that depend on control-system reliability.

### Safety Functions and PLCs

#### Deriving Safety Functions

Each hazard that Step 2 safeguards address is converted into one or more **safety functions**, such as:

- Safe stop when a guard door is opened
- Safe stop when a light curtain is interrupted
- Emergency stop
- Safely limited speed during setup
- Prevention of unexpected start-up during maintenance
- Safe torque off (STO) for a drive

Each safety function consists of **input** (sensor or switch), **logic** (safety relay or safety PLC), and **output** (contactors, safety drive, safety valves). The reliability of the whole chain is what counts, not only the logic solver.

#### Standard PLC Versus Safety PLC

| Aspect | Standard PLC | Safety PLC |
| --- | --- | --- |
| Fault behavior | Not guaranteed on internal faults | Detects faults and drives outputs to a safe state |
| Hardware | Typically single-channel | Redundant, diverse, or certified dual-channel |
| Software | General-purpose instructions | Certified safety function blocks; restricted language subset |
| Certification | Not for safety | Certified to IEC 61508 and ISO 13849-1 (verify the certificate for the exact model and firmware) |
| Role | Process control, diagnostics, HMI | Safety functions up to the certified PL/SIL |

A standard PLC must not be used as the sole means of executing a safety function. It may display status, log faults, and coordinate non-safety tasks.

#### Categories, PL, and SIL

ISO 13849-1 defines **Categories** that describe the structure and fault behavior of an SRP/CS.

| Category | Principle | Fault Behavior | Maximum PL Reachable |
| --- | --- | --- | --- |
| B | Basic components, designed to withstand expected influences | A fault can lead to loss of the safety function | b |
| 1 | Well-tried components and principles, single channel | Loss of function possible, but at lower probability | c |
| 2 | Single channel with periodic test by the machine control | A fault between tests can cause loss of function; the test detects it | d |
| 3 | Single-fault tolerant (typically two channels), some faults detected | A single fault does not lead to loss of function, but accumulation of undetected faults can | d |
| 4 | Single-fault tolerant with high diagnostic coverage | Faults detected in time, accumulation of faults considered | e |

| PL | PFHd Range (per hour) | Approximate SIL Equivalent |
| --- | --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ | None |
| b | $\ge 3 \times 10^{-6}$ to $< 10^{-5}$ | None (SIL 1 lies between b and c) |
| c | $\ge 10^{-6}$ to $< 3 \times 10^{-6}$ | SIL 1 |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ | SIL 2 |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ | SIL 3 |

The achieved PL of a safety function must be **greater than or equal to** the PLr determined by risk assessment.

#### Parameters Determining Achieved PL

| Parameter | Description |
| --- | --- |
| Category | Structure and fault-handling concept |
| $MTTF_d$ | Mean time to dangerous failure of each channel. Classes: low (3 to less than 10 years), medium (10 to less than 30 years), high (30 to 100 years). The value is capped at 100 years per channel. |
| $DC_{avg}$ | Average diagnostic coverage: none (less than 60 percent), low (60 to less than 90), medium (90 to less than 99), high (99 or more) |
| CCF | Common cause failure measures (a scoring list; at least 65 of 100 points is required for Categories 2, 3, and 4) |
| Systematic failure measures | Design, selection, and software practices that avoid systematic faults |
| Software | Requirements for safety-related application software, including the rules for the limited variability language |

### Quantifying Reliability

#### Series Combination of Components

For components in a single channel, failure rates add:

$$MTTF_d = \frac{1}{\sum_{i} \frac{1}{MTTF_{d,i}}}$$

**Example**

A single channel contains an input device (200 years), logic (150 years), a contactor (90 years), and a valve (120 years):

$$MTTF_d = \frac{1}{\frac{1}{200}+\frac{1}{150}+\frac{1}{90}+\frac{1}{120}} \approx \frac{1}{0.03111} \approx 32.1 \text{ years}$$

**Output**

```text
MTTFd = 32.1 years, which falls in the High class (30 to 100 years).
```

#### Electromechanical Components From B10d

For wear-dependent components such as contactors and valves, $MTTF_d$ is derived from the $B_{10d}$ value (number of cycles until 10 percent of the components fail dangerously) and the operating cycles per year:

$$n_{op} = \frac{d_{op} \times h_{op} \times 3600}{t_{cycle}}, \qquad MTTF_d = \frac{B_{10d}}{0.1 \times n_{op}}$$

where $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day, and $t_{cycle}$ is the mean time between cycles in seconds.

**Example**

A contactor has $B_{10d} = 1{,}000{,}000$ cycles. The machine runs 220 days per year, 16 hours per day, with one cycle every 120 s:

$$n_{op} = \frac{220 \times 16 \times 3600}{120} = 105{,}600 \text{ cycles/year}$$



$$MTTF_d = \frac{1{,}000{,}000}{0.1 \times 105{,}600} \approx 94.7 \text{ years}$$

**Output**

```text
n_op = 105,600 cycles/year; MTTFd = 94.7 years (High).
```

#### Two-Channel Architectures

For redundant channels with different $MTTF_d$ values:

$$MTTF_d = \frac{2}{3}\left[MTTF_{dC1} + MTTF_{dC2} - \frac{1}{\frac{1}{MTTF_{dC1}} + \frac{1}{MTTF_{dC2}}}\right]$$

For identical channels this reduces to the single-channel value.

In practice, engineers use a calculation tool (for example, the free SISTEMA tool from the German IFA, or supplier-provided tools and libraries) with manufacturer-supplied safety data rather than hand calculation. The formulas above explain what those tools do.

### Safety Distance and Stopping Time

Detecting a person is useless if the machine cannot stop before they reach the hazard. ISO 13855 gives the minimum distance between a sensing device and the hazard:

$$S = K \times T + C$$

where $S$ is the minimum distance (mm), $K$ is the approach speed (mm/s), $T$ is the total system stopping time (s), and $C$ is an additional distance depending on detection capability.

The stopping time is the sum of the contributions in the safety chain:

$$T = t_1 + t_2$$

where $t_1$ is the response time of the sensing device plus safety logic (including PLC scan and output switching) and $t_2$ is the time for the machine to stop (including drive and brake behavior).

For a vertical light curtain with object resolution $d \le 40$ mm approached perpendicular to the detection plane, a typical form is $K = 2000$ mm/s and $C = 8(d-14)$ mm. If the result exceeds 500 mm, $K = 1600$ mm/s may be used, with a minimum of 500 mm. Other cases (for example, $d > 40$ mm or angled approach) use different constants. Verify the exact rules in the edition of ISO 13855 you apply.

**Example**

A light curtain with $d = 30$ mm and total stopping time $T = 0.3$ s:

$$C = 8(30-14) = 128 \text{ mm}$$



$$S = 2000 \times 0.3 + 128 = 728 \text{ mm} > 500 \text{ mm}$$



$$S = 1600 \times 0.3 + 128 = 608 \text{ mm}$$

**Output**

```text
Minimum safety distance S = 608 mm.
```

**Key Points**

- Measure the real stopping time on the machine. Brake wear, load, and temperature change it, so include margin and a re-test interval.
- If the stopping time is longer than the time needed to reach the hazard, use **guard locking** (ISO 14119) so the guard cannot be opened until the motion has stopped.
- Wiring, scan time, and safety output delays all contribute to $t_1$.

### Safety Requirements Specification

Each safety function should have a written specification. An illustrative vendor-neutral entry:

```yaml
safety_function:
  id: SF-01
  name: Interlocked guard stops infeed pusher
  hazard_ref: HZ-03  # crushing of hand by infeed pusher
  tasks_covered: [jam_clearing, cleaning]
  trigger: Guard door open (two independent position switches)
  safe_state: Pusher valve vented and de-energized; no motion possible
  required_pl: d
  architecture: Category 3, dual-channel
  max_response_time_ms: 150
  stopping_time_measured_ms: 90
  guard_locking: not required  # stopping time shorter than time to reach hazard (justify with ISO 13855 calculation)
  reset: monitored manual reset, located outside the hazard zone with full view of it
  fault_reaction: discrepancy time exceeded -> safe state, latch fault, require reset after repair
  restart: no automatic restart on guard close
  bypass_or_muting: none permitted
  validation_ref: VAL-SF-01
```

Typical content of every entry:

- Trigger, safe state, and operating modes where the function is active
- Required PL or SIL, category, and maximum response time
- Reset and restart behavior (manual, monitored, location)
- Fault reaction and diagnostics
- Interaction with other functions (priority, muting, bypass)
- Behavior on power loss and power restoration

### Worked Example: Infeed Pusher on a Packaging Machine

**Situation:** Operators clear jams at an infeed where a pneumatic pusher moves product. Access occurs about 10 times per shift (more than once per hour of operation).

| Item | Initial Assessment |
| --- | --- |
| Hazard | Crushing of the hand or fingers by the pusher during jam clearing |
| Task and person | Jam clearing by operator, with machine in automatic mode |
| Severity | S2 (irreversible injury, for example crushed or amputated fingers) |
| Exposure | F2 (frequent access) |
| Avoidance | P2 (pusher accelerates quickly, operator cannot reliably withdraw) |
| Initial PLr | e |

**Risk reduction iteration**

1. **Step 1, inherently safe design:** Widen the infeed guides and add a product-presence sensor with automatic jam clearing, so access drops to about once per day. Exposure becomes **F1**. Re-estimate: S2, F1, P2 gives **PLr d**.
2. **Step 2, safeguarding:** Fit an interlocked guard door with two independent position switches (coded type) wired to a safety PLC. The safety PLC drives two redundant safety outputs that vent the pusher valves. Design target: Category 3, $MTTF_d$ high, $DC_{avg}$ medium, giving PL d.
3. **Check for new hazards:** The valve venting could let a gravity-loaded cylinder drop. Add a mechanical stop or load-holding valve (Step 1 measure).
4. **Step 3, information for use:** Procedure for jam clearing, training, signage, and lockout/tagout for maintenance tasks that require removing the guard or entering the machine.
5. **Verification:** Measure stopping time (90 ms), check safety distance or guard-locking need, calculate PL with manufacturer data, and validate by testing (see the verification table).

| Item | Result |
| --- | --- |
| Final required PL | d |
| Achieved PL | d (calculated) |
| Residual risk | Defeat of interlock; unexpected movement during maintenance (covered by lockout/tagout); documented in the manual |

**Key Points**

- Reducing exposure by design (F2 to F1) lowered the PLr from e to d, which reduces cost and complexity. Early design changes are often cheaper than a more demanding safety function.
- The residual risk, such as defeat motivation, must be handled by measures such as coded interlocks and procedures, not ignored.

### Example Implementation

#### Risk Register Utilities in Python

The following sketch implements the risk graph, the $MTTF_d$ derivation from $B_{10d}$, a PFHd-to-PL conversion, and the ISO 13855 light curtain distance for the simple case. It is a teaching sketch and not a certified calculation tool. Verify constants against the standard editions you apply.

```python
RISK_GRAPH = {
    ("S1", "F1", "P1"): "a",
    ("S1", "F1", "P2"): "b",
    ("S1", "F2", "P1"): "b",
    ("S1", "F2", "P2"): "c",
    ("S2", "F1", "P1"): "c",
    ("S2", "F1", "P2"): "d",
    ("S2", "F2", "P1"): "d",
    ("S2", "F2", "P2"): "e",
}

# (PL, lower bound inclusive, upper bound exclusive) in dangerous failures per hour
PL_BANDS = [
    ("e", 1e-8, 1e-7),
    ("d", 1e-7, 1e-6),
    ("c", 1e-6, 3e-6),
    ("b", 3e-6, 1e-5),
    ("a", 1e-5, 1e-4),
]


def required_pl(severity: str, frequency: str, avoidance: str) -> str:
    """Return PLr from the ISO 13849-1 risk graph parameters."""
    return RISK_GRAPH[(severity, frequency, avoidance)]


def pl_from_pfhd(pfhd: float) -> str:
    """Map PFHd (1/h) to a PL band. Values below 1e-8 are still reported as 'e'."""
    if pfhd < 1e-7:
        return "e"
    for pl, low, high in PL_BANDS:
        if low <= pfhd < high:
            return pl
    raise ValueError("PFHd outside the PL a to e range")


def mttfd_from_b10d(b10d: float, d_op: float, h_op: float, t_cycle_s: float) -> float:
    """MTTFd in years from B10d, operating days/year, hours/day, and cycle time in seconds."""
    n_op = d_op * h_op * 3600.0 / t_cycle_s
    return b10d / (0.1 * n_op)


def mttfd_class(mttfd_years: float) -> str:
    capped = min(mttfd_years, 100.0)  # per-channel cap in the standard
    if capped < 3:
        return "Not acceptable (below 3 years)"
    if capped < 10:
        return "Low"
    if capped < 30:
        return "Medium"
    return "High"


def safety_distance_mm(total_stop_s: float, resolution_mm: float) -> float:
    """ISO 13855-style distance for a vertical light curtain, d <= 40 mm, perpendicular approach."""
    if resolution_mm > 40:
        raise ValueError("This sketch covers d <= 40 mm only")
    c = max(0.0, 8.0 * (resolution_mm - 14.0))
    s = 2000.0 * total_stop_s + c
    if s > 500.0:
        s = max(1600.0 * total_stop_s + c, 500.0)
    return s


if __name__ == "__main__":
    print("PLr:", required_pl("S2", "F1", "P2"))
    mttfd = mttfd_from_b10d(1_000_000, 220, 16, 120)
    print(f"MTTFd: {mttfd:.1f} years -> {mttfd_class(mttfd)}")
    print("PL from PFHd 2.0e-7:", pl_from_pfhd(2.0e-7))
    print(f"Safety distance: {safety_distance_mm(0.3, 30):.1f} mm")
```

**Output**

```text
PLr: d
MTTFd: 94.7 years -> High
PL from PFHd 2.0e-7: d
Safety distance: 608.0 mm
```

#### Non-Safety Diagnostic Mapping in the Standard PLC

A standard PLC can present the status of safety functions to the HMI. This logic only reports status. It is not part of the safety function. Tag names are illustrative, and the status bits are assumed to be provided by the safety PLC through a certified or otherwise validated communication method.

```iecst
(* Diagnostic status for HMI only. NOT part of the safety function. *)
IF Safety_Fault_Latched THEN
    Diag_Status := 3;   (* safety fault, reset after repair *)
ELSIF NOT Safety_GuardDoor_Closed THEN
    Diag_Status := 1;   (* guard open *)
ELSIF Safety_Reset_Required THEN
    Diag_Status := 2;   (* waiting for monitored reset *)
ELSE
    Diag_Status := 0;   (* ready *)
END_IF;
```

Add logic only to inform. Any logic that changes the way a safety output behaves belongs in the safety program, under the safety change process.

### Verification and Validation

**Verification** confirms that the design meets the specification (calculations, architecture review, code review). **Validation** confirms that the safety function achieves the intended risk reduction in the real machine (analysis and testing). ISO 13849-2 provides the framework, including fault lists and fault exclusion rules.

| Activity | What to Check |
| --- | --- |
| Design review | Architecture, category, component selection, manufacturer safety data, installation instructions |
| Calculation | PL or SIL from $MTTF_d$, $DC_{avg}$, CCF, and architecture, using manufacturer data |
| Functional test | Each trigger causes the safe state; each safe state is maintained; reset and restart behave as specified |
| Response time measurement | Total stopping time $T$ against the safety distance calculation |
| Fault injection | Disconnect one channel, short channels together, introduce a discrepancy, remove supply, and confirm detection and safe reaction |
| Power loss and restoration | Safe state on loss of power; no unexpected start-up on restoration |
| Software review | Safety program follows the structured development process; certified function blocks used correctly; code review and simulation or test of all branches; version and checksum recorded |
| Access control | Safety program protected by password or signature; change process defined |
| EMC and environment | Operation within environmental limits, with immunity as specified |
| Defeat resistance | Interlocks cannot be bypassed with simple means |

**Key Points**

- Re-validate after any change to safety hardware, safety software, parameters, wiring, or the mechanical behavior that affects stopping time.
- Keep **test evidence**: procedures, results, dates, tester, tool versions, and software checksums.
- Add periodic **proof tests** where the architecture requires them to detect accumulated faults. The interval comes from the reliability calculation and manufacturer instructions.

### Documentation and Lifecycle

A risk assessment is a **living document**. Typical contents:

- Scope, machine limits, team members, and date
- Task and hazard list with hazardous situations
- Risk estimation parameters and justification, including method and scales
- Protective measures selected, with the iteration history
- Safety function specifications and PL/SIL calculations
- Validation records
- Residual risk and information for use
- Reference to standards and edition used

In the EU this feeds the **technical file**, the **EU declaration of conformity**, and **CE marking**. In other regions it supports compliance programs, internal procedures, and incident investigation.

**Triggers for re-assessment**

- Modification of the mechanical design, speed, force, or layout
- Change to the PLC program, safety program, drives, or network architecture
- New product, tooling, or material
- Accident, near miss, or recurring bypass of a safeguard
- Change in operator tasks, shift pattern, or staffing
- Integration of the machine into a line or cell with other machines
- New cybersecurity exposure that could affect safety functions (for example, remote access to safety controllers). IEC TR 63074 addresses security aspects of functional safety for machinery control systems.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Assessing only normal production | Missed hazards during setup, jam clearing, maintenance | Task-based analysis of all life-cycle phases |
| Ignoring foreseeable misuse | Interlocks defeated, workarounds | Interview operators, design defeat resistance |
| Assigning PLr by guesswork | Over- or under-designed safety functions | Documented S, F, P justification and consistent scales |
| Treating emergency stop as the primary safeguard | Unprotected routine access | Use proper safeguarding (Step 2) and keep E-stop as complementary |
| Using a standard PLC for a safety function | No guaranteed safe behavior on faults | Use certified safety hardware and software |
| Ignoring stopping time | Hazard reached before motion stops | Measure $T$, calculate $S$, use guard locking if needed |
| Relying on warnings and training | Weak, unreliable risk reduction | Apply design and guarding first |
| Performing the assessment after the design is frozen | Costly retrofits | Start at concept stage and iterate |
| Not updating after PLC changes | Safety function silently invalidated | Change management with re-validation |
| Muting or bypass without assessment | Unprotected exposure | Treat muting and bypass as safety functions with their own risk assessment |
| Mixing scoring methods between assessors | Unreproducible results | Define scales and criteria first, and train assessors |
| Missing interactions between machines | Unassessed hazards in lines and cells | Assess the integrated system, including interfaces |

### Assessment Checklist

1. Machine limits (use, space, time, environment) are defined and recorded.
2. All tasks in all life-cycle phases are listed.
3. Hazards, hazardous situations, and hazardous events are identified per task.
4. Estimation method, scales, and tolerance criteria are defined before scoring.
5. Risk is estimated before and after each protective measure.
6. The three-step method is followed in order.
7. Each safety function has a specification with PLr or SIL, response time, reset, and fault reaction.
8. Achieved PL or SIL is calculated from manufacturer data and meets the requirement.
9. Stopping time and safety distance are verified by measurement.
10. Safety software is developed, reviewed, protected, and version-controlled.
11. Validation tests, including fault injection, are documented.
12. Residual risks are communicated in instructions and procedures.
13. Re-assessment triggers and owners are defined.

**Conclusion**

Risk assessment and risk reduction convert the question "is this machine safe?" into a repeatable engineering process: define limits, identify hazards task by task, estimate and evaluate risk, and reduce it in priority order from inherently safe design through safeguarding to information for use. For PLC-controlled machines, the process produces the specification of each safety function: its trigger, safe state, response time, and required reliability (PLr or SIL). Achieving and proving that reliability depends on architecture, diagnostics, component data, safe software practices, measured stopping times, and disciplined validation. Because the machine, software, and use change over time, the assessment must be maintained as a living record under change control.

**Next Steps**

- Perform a task-based hazard identification on a real or simulated machine, including maintenance and jam-clearing tasks.
- Derive the PLr for three hazards with the risk graph and document the justification for each S, F, and P choice.
- Calculate the achieved PL of a two-channel guard interlock using manufacturer safety data and a calculation tool.
- Measure the stopping time of an axis and verify the safety distance for a light curtain.
- Write a safety requirements specification and validation plan for one safety function.

**Related Topics**

- Safety PLC architecture, safe I/O, and safety networks
- Performance Level calculation with SISTEMA and manufacturer libraries
- Safeguarding devices: interlocks, light curtains, laser scanners, and two-hand controls
- Emergency stop circuits and stop categories (IEC 60204-1)
- Safe drive functions: Safe Torque Off, Safe Stop 1, safely limited speed
- Lockout/tagout and prevention of unexpected start-up
- Safety software development: V-model, function blocks, and PLCopen Safety
- Robot and collaborative robot safety (ISO 10218, ISO/TS 15066)
- Cybersecurity and functional safety interaction (IEC TR 63074, IEC 62443)
- Machinery regulations and conformity assessment (EU Machinery Regulation, OSHA, ANSI B11)