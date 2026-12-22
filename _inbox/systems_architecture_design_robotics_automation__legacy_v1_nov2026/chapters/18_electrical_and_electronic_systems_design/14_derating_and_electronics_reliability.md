## Derating and Electronics Reliability


### Overview

Derating is the deliberate practice of operating an electronic component or assembly below its rated electrical, thermal, or mechanical limits so that stress is reduced and useful life, margin, and predictability increase. Reliability engineering is the broader discipline of quantifying, predicting, and improving the probability that a system performs its intended function for a specified time under stated conditions.

In robotics and automation, electronics face sustained vibration, wide ambient temperature swings, power-stage thermal cycling, inductive switching transients, dust, humidity, and long duty cycles (often 24/7 for a decade or more). A drive board, sensor interface, or safety controller rated for "25 °C datasheet conditions" will rarely see those conditions. Derating bridges the gap between datasheet ratings (which are test-condition limits, not recommended operating points) and real field stress.

**Key Points**

- A datasheet rating is a limit that guarantees survival under defined test conditions, not a target operating point.
- Failure mechanisms are largely stress-driven: temperature, voltage, current, humidity, vibration, and cycling each accelerate specific wear-out processes.
- Temperature is the dominant life-limiting variable for most electronics; junction and hot-spot temperatures matter more than ambient.
- Derating reduces failure rate but has cost, size, and efficiency trade-offs, so it must be applied deliberately, per component class and per criticality.
- Reliability is demonstrated by combining prediction (models), design margin (derating, worst-case analysis), and evidence (accelerated and field testing).

### Reliability Fundamentals

#### Core Definitions

| Term | Meaning |
| --- | --- |
| Reliability $R(t)$ | Probability that an item performs its function without failure for time $t$ under stated conditions |
| Failure rate $\lambda(t)$ | Instantaneous conditional failure rate (failures per unit time per surviving unit) |
| FIT | Failures in time: failures per $10^{9}$ device-hours |
| MTTF | Mean time to failure (non-repairable items) |
| MTBF | Mean time between failures (repairable items) |
| MTTR | Mean time to repair |
| Availability $A$ | Fraction of time the system is operational |
| $B_{10}$ / $L_{10}$ | Cycles or hours at which 10% of a population has failed (common for relays, contactors, bearings, fans) |

For a constant failure rate $\lambda$ (the flat region of the bathtub curve):

$$R(t) = e^{-\lambda t}, \qquad \text{MTTF} = \frac{1}{\lambda}$$

**Example**

A component with $\lambda = 100\ \text{FIT} = 10^{-7}\ \text{h}^{-1}$ has $\text{MTTF} = 10^{7}\ \text{h}$ (about 1140 years). Over a 10-year mission ($t \approx 87{,}600\ \text{h}$):

$$R = e^{-10^{-7} \times 87{,}600} \approx 0.9913$$

So roughly 0.87% of units are expected to fail within 10 years.

**Conclusion**: A very large MTTF does not mean a single unit lasts that long. MTTF describes population behavior during the constant-rate phase and says nothing about wear-out, which occurs outside that phase.

#### The Bathtub Curve

```mermaid
flowchart LR
    A[Infant mortality: decreasing failure rate] --> B[Useful life: roughly constant failure rate]
    B --> C[Wear-out: increasing failure rate]
    A -.mitigated by.-> D[Burn-in, ESS, process control, incoming inspection]
    B -.mitigated by.-> E[Derating, margin, protection]
    C -.mitigated by.-> F[Life-limited part replacement, design for lifetime, prognostics]
```

- **Infant mortality**: latent manufacturing and assembly defects (solder voids, weak bonds, contamination). Reduced by burn-in or environmental stress screening (ESS) and process controls.
- **Useful life**: random failures from overstress events and residual defects. Derating and protection dominate here.
- **Wear-out**: cumulative damage mechanisms (electromigration, solder fatigue, electrolytic capacitor dry-out, connector wear, bearing wear). Only design-for-lifetime and scheduled replacement address this.

#### Weibull Model

Wear-out is commonly modeled with the two-parameter Weibull distribution:

$$R(t) = \exp\!\left[-\left(\frac{t}{\eta}\right)^{\beta}\right]$$

where $\eta$ is the characteristic life (63.2% failed) and $\beta$ is the shape parameter: $\beta < 1$ indicates infant mortality, $\beta \approx 1$ random failures, and $\beta > 1$ wear-out.

**Example**

A fan with $\eta = 50{,}000\ \text{h}$ and $\beta = 3$ has reliability at 30,000 h of:

$$R = \exp\!\left[-(0.6)^3\right] = \exp(-0.216) \approx 0.806$$

So about 19% are expected to have failed by 30,000 h, despite a characteristic life of 50,000 h.

#### Series and Redundant Systems

For a series system of independent elements, failure rates add:

$$\lambda_{sys} = \sum_{i}\lambda_i, \qquad R_{sys} = \prod_i R_i$$

For two identical parallel (active redundant) elements:

$$R_{sys} = 1 - (1 - R)^2$$

Redundancy improves reliability only if failures are independent; common-cause failures (shared supply, shared connector, shared environment) limit the benefit.

### Stress-Failure Relationships

#### Temperature: The Arrhenius Model

Many chemical and diffusion-driven failure mechanisms follow the Arrhenius relationship. The acceleration factor between a use temperature $T_{use}$ and a higher stress temperature $T_{stress}$ (both in kelvin) is:

$$AF = \exp\!\left[\frac{E_a}{k}\left(\frac{1}{T_{use}} - \frac{1}{T_{stress}}\right)\right]$$

where $E_a$ is the activation energy (eV) and $k = 8.617\times10^{-5}\ \text{eV/K}$.

**Example**

For $E_a = 0.7\ \text{eV}$, comparing operation at a junction temperature of 85 °C (358.15 K) versus 105 °C (378.15 K):

$$AF = \exp\!\left[\frac{0.7}{8.617\times10^{-5}}\left(\frac{1}{358.15} - \frac{1}{378.15}\right)\right] \approx \exp(8124 \times 1.477\times10^{-4}) \approx \exp(1.20) \approx 3.3$$

The 20 °C reduction lowers the modeled failure rate of that mechanism by about a factor of 3.3.

**Conclusion**: Activation energy depends strongly on the mechanism. The value 0.7 eV is a common illustrative figure, not a universal constant. [Inference: real $E_a$ values range from roughly 0.3 eV to above 1.0 eV depending on mechanism and technology; use vendor or qualification data when available.]

#### The 10-Degree Rule (Electrolytic Capacitors)

Aluminum electrolytic capacitor life approximately doubles for each 10 °C reduction in core temperature:

$$L = L_0 \cdot 2^{\frac{T_0 - T}{10}}$$

**Example**

A capacitor rated 5000 h at 105 °C, operated at a core temperature of 65 °C:

$$L = 5000 \times 2^{4} = 80{,}000\ \text{h} \approx 9.1\ \text{years}$$

Ripple current self-heating raises the core temperature above ambient, so the ripple current loading and the capacitor's ESR must be included in the thermal estimate. Manufacturer life models also account for applied voltage, so treat this as a first estimate.

#### Voltage Stress

- **Dielectric breakdown and time-dependent dielectric breakdown (TDDB)** in ICs and capacitors accelerate roughly exponentially with field strength.
- **Ceramic capacitors** lose effective capacitance with DC bias (a Class II X5R/X7R part can retain well under half of its nominal value near its rated voltage) and can crack under board flexure.
- **Semiconductor overvoltage**: transient overshoot above absolute maximum ratings causes immediate or latent damage even if brief.

#### Current Stress and Electromigration

Metal interconnect lifetime in ICs follows Black's equation:

$$\text{MTTF} = A\,J^{-n}\exp\!\left(\frac{E_a}{kT}\right)$$

where $J$ is current density and $n$ is typically near 2. [Inference: exact exponent depends on process technology.] On PCBs, high current density in traces, vias, and connector contacts causes thermal rise and accelerated degradation.

#### Thermal Cycling: Coffin-Manson

Solder joint fatigue from repeated temperature swings follows a Coffin-Manson-type relationship. The cycles to failure scale as:

$$N_f \propto (\Delta T)^{-q}$$

and the acceleration factor between a field swing $\Delta T_{use}$ and a test swing $\Delta T_{test}$ is:

$$AF = \left(\frac{\Delta T_{test}}{\Delta T_{use}}\right)^{q}$$

**Example**

With $q \approx 2.5$ [Inference: typical range for SnAgCu solder is roughly 1.9 to 2.7 depending on package and test conditions], a test swing of 100 °C versus a field swing of 40 °C gives $AF = (2.5)^{2.5} \approx 9.9$.

Coefficient of thermal expansion (CTE) mismatch between package, solder, and board drives the strain; large ceramic packages and BGAs on standard FR-4 are most vulnerable.

#### Humidity and Corrosion

Peck's model combines humidity and temperature:

$$AF = \left(\frac{RH_{stress}}{RH_{use}}\right)^{n}\exp\!\left[\frac{E_a}{k}\left(\frac{1}{T_{use}} - \frac{1}{T_{stress}}\right)\right]$$

Moisture drives corrosion, electrochemical migration (dendrites and conductive anodic filament, CAF), and leakage. Conformal coating and sealed enclosures mitigate these.

#### Vibration and Mechanical Shock

- High-cycle fatigue of leads, solder joints, and heavy components (inductors, electrolytics, connectors).
- Fatigue life vs. stress follows a Basquin-type power law; random vibration life is often assessed using Miner's rule for cumulative damage.
- Resonances of the PCB and of tall components amplify the local stress. Board stiffness, mounting-point spacing, and staking or underfill adjust the natural frequency.

Miner's rule for cumulative damage over several load levels $i$:

$$D = \sum_i \frac{n_i}{N_i} \quad \text{(failure expected as } D \to 1\text{)}$$

### Derating Principles

#### Concept

Let $S_{rated}$ be the maximum rated stress and $S_{applied}$ the worst-case applied stress. The **derating factor** and **margin** are:

$$DF = \frac{S_{applied}}{S_{rated}}, \qquad \text{Margin} = 1 - DF$$

A component rated 100 V and operated at most at 60 V has $DF = 0.6$ (40% margin).

**Worst-case applied stress** must include tolerances, transients that the protection does not remove, temperature, and end-of-life parameter drift, not just nominal operating conditions.

#### What Derating Does and Does Not Do

- It reduces the rate of stress-driven degradation and provides margin against unmodeled conditions (tolerances, transients, aging).
- It does **not** eliminate infant mortality defects, design errors, or software faults.
- It does not substitute for protection circuits, worst-case analysis, or testing.

#### Derating Workflow

```mermaid
flowchart TD
    A[Identify environment and mission profile: temperature, vibration, duty cycle, life] --> B[Choose derating policy by criticality: commercial / industrial / high-reliability]
    B --> C[Extract worst-case stresses per component: voltage, current, power, temperature]
    C --> D[Compute derating ratios against rated limits]
    D --> E{Within policy limits?}
    E -->|No| F[Redesign: larger part, heat sinking, lower stress, parallel parts, protection]
    F --> C
    E -->|Yes| G[Document stress analysis in a derating report]
    G --> H[Verify by measurement: thermal survey, voltage/current probing]
    H --> I[Review with reliability and safety teams; update with design changes]
```

### Component-Class Derating Guidelines

The following figures are **illustrative starting points** commonly seen in industrial practice; they are not a standard. [Inference: adopt the policy required by your customer, industry standard, or internal reliability program, and confirm against manufacturer application notes.] Established reference policies include NASA/ESA/MIL-lineage documents (for example MIL-STD-975, NASA EEE-INST-002, ECSS-Q-ST-30-11, and GSFC guidelines), which are more conservative than typical industrial practice.

| Component | Stress parameter | Typical industrial derating target |
| --- | --- | --- |
| Resistors (film) | Power | 50% of rated power at the operating ambient (after the manufacturer's power-vs-temperature curve) |
| Resistors | Voltage | 75% or less of rated working voltage; watch pulse limits |
| Ceramic capacitors (MLCC) | Voltage | 50-70% of rated voltage; larger margin for Class II dielectrics given DC bias loss |
| Aluminum electrolytic | Voltage | 70-80% of rated voltage |
| Aluminum electrolytic | Ripple current | Within the rated ripple at the operating temperature, with life-model check |
| Tantalum (MnO2) | Voltage | 50% or lower for low-impedance supplies (surge failure risk); polymer types allow higher ratios |
| Film capacitors | Voltage | 70-80% (higher derating for AC, pulse, and high dV/dt) |
| Inductors / transformers | Current | 70-80% of saturation and thermal-rated current; check temperature rise |
| Diodes | Reverse voltage / forward current | 70-80% of $V_{RRM}$; 50-80% of $I_F$ at operating case temperature |
| Zener / TVS | Power / pulse | Average power at or below 50% of rating; verify surge waveform rating |
| Bipolar / MOSFET / IGBT | Voltage ($V_{DS}$, $V_{CE}$) | 70-80% of the rated breakdown voltage including switching overshoot |
| Power semiconductors | Current | Below 70-80% of the rated current at operating case temperature; safe operating area (SOA) check |
| Power semiconductors | Junction temperature | At least 20-25 °C below $T_{J,max}$ (many programs specify 105-125 °C maximum for $T_J$ in a 150 °C-rated part) |
| ICs (digital/analog) | Supply voltage | Within recommended operating conditions, not absolute maximum; maintain margin on input overshoot |
| ICs | Junction temperature | 20-25 °C or more below $T_{J,max}$ |
| Connectors / contacts | Current | 50-80% of rated current with contact temperature-rise check, reduced further for high contact density |
| Relays / contactors | Contact current and load type | 50-75% of resistive rating for inductive and DC loads; use $B_{10d}$ data for cycling |
| Fuses | Current | Normal operating current at or below about 75% of rated current, corrected for temperature |
| Fans / motors / bearings | Temperature and duty | Life follows $L_{10}$ versus temperature; derate speed and temperature for long life |
| Batteries / supercapacitors | State of charge, depth of discharge, temperature | Limit charge voltage, depth of discharge, and charge rate to extend cycle life |
| Crystals / oscillators | Drive level | Within the specified drive level; avoid overdrive |
| Optocouplers | Forward current (LED) | Include CTR degradation over life (commonly allow 50% or greater CTR loss in the design margin) |

#### Power Derating Curves

Most components specify maximum power versus temperature. Above a knee temperature $T_k$, allowed power decreases linearly to zero at the maximum temperature $T_{max}$:

$$P_{max}(T) = P_{rated}\,\frac{T_{max} - T}{T_{max} - T_k} \quad (T > T_k)$$

**Example**

A resistor rated 0.25 W up to $T_k = 70\,°\text{C}$ and 0 W at $T_{max} = 155\,°\text{C}$. At 100 °C ambient:

$$P_{max} = 0.25 \times \frac{155 - 100}{155 - 70} = 0.25 \times 0.647 \approx 0.162\ \text{W}$$

With a 50% policy applied to this allowed value, the circuit should dissipate no more than about 0.081 W in that resistor at 100 °C.

**Conclusion**: Apply the temperature-derated rating first, then the policy factor. Applying the policy factor to the 25 °C rating alone understates the stress in hot environments.

### Thermal Management for Reliability

#### Junction Temperature Estimation

$$T_J = T_A + P_D\,\theta_{JA}$$

or with a known case temperature:

$$T_J = T_C + P_D\,\theta_{JC}$$

where $\theta_{JA}$ and $\theta_{JC}$ are thermal resistances (°C/W). The datasheet $\theta_{JA}$ is measured on a standardized test board and often understates the real value in an enclosure; measure case or board temperature and calculate $T_J$ from $\theta_{JC}$ or from a characterization parameter $\Psi_{JT}$ when possible.

**Example**

A MOSFET dissipates $P_D = 3\ \text{W}$ with $\theta_{JC} = 1.5\,°\text{C/W}$ and measured case temperature $T_C = 88\,°\text{C}$:

$$T_J = 88 + 3 \times 1.5 = 92.5\,°\text{C}$$

If the derating policy limits $T_J$ to 110 °C, the margin is 17.5 °C.

#### Conduction Loss Temperature Dependence

MOSFET on-resistance rises with temperature (often by roughly 50-100% from 25 °C to 125 °C, device dependent), so losses must be evaluated at the hot operating point, not the 25 °C datasheet value. This creates a positive feedback loop if cooling is marginal.

#### Thermal Design Practices

- Place heat-generating components away from temperature-sensitive parts (electrolytics, precision references, crystals).
- Use copper pours, thermal vias, and heat spreaders; specify thermal interface materials with known long-term behavior (pump-out, dry-out).
- Use forced air or conduction cooling with fan life and filter clogging considered; include airflow monitoring or temperature sensing with derating or shutdown behavior.
- Design for the **maximum ambient plus enclosure temperature rise plus solar or adjacent-equipment heating**, not just room temperature.
- Include **thermal foldback** in firmware (reduce current or speed at elevated temperature) as a protective measure rather than a first-line design approach.

### Reliability Prediction Methods

| Method | Basis | Notes |
| --- | --- | --- |
| MIL-HDBK-217F | Parts-count and parts-stress empirical models | Long-standing, widely referenced; no longer maintained and often criticized as pessimistic or inaccurate for modern parts |
| Telcordia SR-332 | Empirical models with field/lab data adjustments | Common in telecom and industrial electronics |
| FIDES | Physics-of-failure-informed, includes process/application factors | Used in European aerospace and defense |
| IEC TR 62380 / IEC 61709 | Reference conditions for failure rates and conversion models | Standardized component failure-rate data |
| SN 29500 (Siemens) | Failure-rate database with stress-based conversion | Widely used in industrial automation, including functional-safety calculations |
| Physics of Failure (PoF) | Mechanism-specific models (Arrhenius, Coffin-Manson, Black, Miner) | Identifies dominant wear-out mechanisms and supports accelerated tests; needs design detail |
| Field data / Bayesian updating | Observed failures combined with prior models | Best accuracy once fielded units accumulate hours |

Handbook predictions are best used for **relative comparison and design trade-offs**, not as guaranteed field failure rates. [Inference: absolute predicted MTBF values from handbook methods often differ from field experience by large factors.]

#### Parts-Stress Failure Rate Form

Many handbook models take the form:

$$\lambda_p = \lambda_b\,\pi_T\,\pi_S\,\pi_Q\,\pi_E\cdots$$

where $\lambda_b$ is the base failure rate and the $\pi$ factors adjust for temperature, electrical stress ratio, quality level, and environment. Derating enters through $\pi_S$ and $\pi_T$, which is why lower stress ratios directly reduce predicted failure rate.

**Example**

Assume a component's stress factor scales as $\pi_S = 0.1\,e^{3S}$ (illustrative form) where $S$ is the stress ratio. Moving from $S = 0.8$ to $S = 0.5$:

$$\frac{\pi_S(0.5)}{\pi_S(0.8)} = e^{3(0.5 - 0.8)} = e^{-0.9} \approx 0.41$$

The modeled failure rate falls by about 59% for that factor alone. [Inference: the functional form here is illustrative only; actual models are tabulated per part type.]

#### System-Level Roll-Up

```mermaid
flowchart TD
    A[Bill of materials with part types and quantities] --> B[Assign base failure rates per part]
    B --> C[Apply stress, temperature, quality, environment factors]
    C --> D[Sum failure rates per assembly: series model]
    D --> E[Model redundancy, diagnostics, and repair in system model: RBD / fault tree / Markov]
    E --> F[Compute system MTBF, availability, and dangerous-failure rates]
    F --> G[Identify dominant contributors and update design]
    G -->|iterate| C
```

- **Reliability block diagrams (RBD)** model series/parallel structure.
- **Fault tree analysis (FTA)** starts from a top event (for example, unexpected motion) and traces contributing failures.
- **Markov models** handle repairable systems, diagnostics, and dependent failures.
- **FMEA/FMECA** (design and process) enumerates failure modes, effects, and criticality, feeding derating priorities and diagnostic coverage targets.

### Design for Reliability Practices

#### Worst-Case and Tolerance Analysis

- **Worst-Case Circuit Analysis (WCCA)**: evaluates circuit behavior at extreme combinations of component tolerance, temperature, supply voltage, and end-of-life drift. It ensures that derating is based on real extremes and that the circuit still functions.
- **Monte Carlo analysis**: statistical tolerance evaluation for yield and probability of out-of-spec behavior.
- **Stress analysis / derating report**: a table listing each component's applied stress, rating, ratio, and policy compliance, signed off at design review.

#### Component Selection

- Choose components with appropriate **temperature grade** (commercial 0 to 70 °C, industrial -40 to 85 °C, extended/automotive -40 to 125 °C or higher), and confirm that the grade covers the internal hot spot, not merely ambient.
- Prefer **qualified families** (AEC-Q100/Q101/Q200 for automotive-grade ICs, discretes, and passives) where mission profiles are demanding, noting that qualification is a screening benefit, not a guarantee.
- Avoid **wear-out-limited parts** in critical paths when alternatives exist: electrolytic capacitors (use polymer or film where feasible), mechanical relays (use solid-state where suitable), fans (use passive cooling), potentiometers, and low-cycle connectors.
- Manage **obsolescence and counterfeit risk** with approved vendor lists, authorized distributors, and lifecycle monitoring.
- Specify **second sources** with verified equivalence, since substitutions can change parameters such as leakage, ESR, and thermal resistance.

#### Protection and Robust Design

- Protect against overvoltage, reverse polarity, inrush, short circuit, and ESD (see transient protection design) because worst-case transients determine real stress far more than nominal values.
- Use **soft-start and inrush limiting** to reduce stress on capacitors, connectors, and fuses.
- Design for **graceful degradation**: sensors and communications with timeouts, plausibility checks, and defined safe states.
- Apply **single-point-of-failure analysis** to identify components whose failure stops the system and decide whether redundancy, monitoring, or derating is most appropriate.

#### Mechanical and Assembly Reliability

- Keep heavy components close to board supports, and stake or adhesive-bond tall parts when vibration is significant.
- Match CTE where possible; use underfill or corner bonding for large BGAs in high-vibration or thermal-cycling environments.
- Use **conformal coating** and appropriate cleanliness levels to address humidity and contamination (ionic residues cause leakage and electrochemical migration).
- Control solder process quality (profile, stencil, paste, voiding limits); follow IPC Class 2 or 3 workmanship as required.
- Avoid placing vias or traces in board-flex zones and near depaneling edges.

### Accelerated Life and Reliability Testing

| Test | Purpose | Typical stress |
| --- | --- | --- |
| HALT (Highly Accelerated Life Test) | Find design weaknesses and operating/destruct limits | Step stress in temperature, rapid thermal transitions, multi-axis vibration |
| HASS / ESS (Highly Accelerated Stress Screen / Environmental Stress Screening) | Screen production for latent defects | Shortened, profile-based stresses below destruct limits |
| HTOL (High Temperature Operating Life) | IC/board life under elevated temperature and bias | Elevated $T_J$ and voltage for hundreds to thousands of hours |
| Thermal cycling | Solder joint fatigue, CTE mismatch | Repeated swings, for example -40 to +125 °C |
| Power cycling | Fatigue in power semiconductors and bond wires | On/off cycles that produce junction temperature swings |
| Damp heat / THB / HAST | Humidity, corrosion, migration | 85 °C / 85% RH (THB); higher-temperature pressurized variants for shorter duration |
| Vibration and shock | Mechanical fatigue, connector fretting | Random vibration and shock profiles per the application |
| Burn-in | Precipitate infant mortality failures | Elevated temperature with powered operation |
| Salt fog, chemical, dust (IP) | Environmental sealing | Standardized environmental exposures |

**Acceleration-factor planning**: combine models (for example Arrhenius for temperature, Coffin-Manson for thermal cycling) to translate test duration into equivalent field life, using a mission profile with realistic temperature distribution and cycling count.

#### Sample Size and Confidence (Zero-Failure Demonstration)

For a constant failure rate and a test that observes no failures, the total accumulated unit-hours needed to demonstrate a failure rate $\lambda$ at confidence $C$ is:

$$T_{total} = \frac{-\ln(1-C)}{\lambda}$$

**Example**

To show $\lambda \le 1000\ \text{FIT} = 10^{-6}\ \text{h}^{-1}$ with 90% confidence and zero failures:

$$T_{total} = \frac{-\ln(0.1)}{10^{-6}} \approx 2.30\times10^{6}\ \text{unit-hours}$$

That is about 2300 units tested for 1000 hours. Applying an acceleration factor (for example 10 from elevated temperature) reduces the required test time proportionally, provided the failure mechanism is the one the acceleration model addresses.

**Conclusion**: Demonstrating high reliability with very few failures requires large unit-hours or high acceleration factors, which is why derating, PoF analysis, and HALT are used alongside statistical demonstration.

### Relationship to Functional Safety

Reliability and functional safety are related but not identical. Reliability concerns the probability of any failure; safety concerns the probability of dangerous failures and the detection of faults.

- Safety standards (ISO 13849-1, IEC 61508, IEC 62061) require failure-rate data for components, diagnostic coverage, and common-cause evaluation.
- Failure-rate sources such as SN 29500, IEC 61709, and manufacturer FIT data or safety manuals feed PFHd and SIL calculations.
- Derating lowers the random hardware failure rate and therefore improves the achievable PFH, but it does not substitute for diagnostics, redundancy, or systematic-fault controls (software lifecycle, review, testing).
- **Safe failure fraction and diagnostic coverage** (from FMEDA) describe how many failures are detected or safe; FMEDA (Failure Modes, Effects, and Diagnostic Analysis) is the typical method for this calculation.

### Prognostics, Condition Monitoring and Field Feedback

- **Built-in monitoring**: temperature sensors on power stages, supply voltage monitors, ripple measurement, fan tachometers, and current sense trending.
- **Canary and precursor indicators**: increasing ESR of electrolytic capacitors, rising on-resistance, growing thermal resistance (degrading thermal interface), or increasing communication error rates can foreshadow wear-out.
- **Usage logging**: operating hours, thermal cycle counts, peak temperatures, and overload events allow estimation of consumed life (damage accumulation with Miner's rule or equivalent).
- **Field failure analysis (FRACAS)**: a closed-loop failure reporting, analysis, and corrective action system that feeds root causes back into derating policy and design rules.
- **Preventive replacement**: fans, electrolytics in high-ripple stages, batteries, relays, and connectors can be scheduled based on consumed life rather than waiting for failure.

### Worked Example: Reliability Review of a 48 V Servo Drive Power Stage

**Requirements**: A 48 V, 15 A continuous servo drive for a mobile manipulator. Ambient range -20 to +60 °C inside an enclosure with an additional 15 °C self-heating rise. Target life 10 years at 4000 operating hours per year with an 8-hour daily thermal cycle.

**Analysis and decisions**

1. **Mission profile**: worst-case internal ambient $T_A = 75\,°\text{C}$. Thermal cycling amplitude approximately 60 °C per day (for estimating fatigue), with roughly $10 \times 365 = 3650$ major cycles over life.
2. **MOSFET selection**: a 100 V rated device for a 48 V bus (up to about 58 V during regeneration plus overshoot). Derating ratio at the expected maximum bus of 58 V plus 15 V switching overshoot gives $73/100 = 0.73$, within a 0.8 policy. A 60 V device would have exceeded policy ($73/60 > 1$) and was rejected.
3. **Junction temperature**: measured conduction and switching loss of 2.4 W per device, $\theta_{JC} = 1.0\,°\text{C/W}$, case temperature measured at 100 °C in the hot enclosure: $T_J = 100 + 2.4 \times 1.0 = 102.4\,°\text{C}$. With a $T_{J,max}$ of 175 °C and a policy limit of 125 °C, the margin is about 22 °C.
4. **Bus capacitors**: aluminum electrolytics rated 105 °C, 63 V, 70% voltage policy (44 V nominal limit) fails against the 58 V regeneration peak. The design adds a brake chopper with hardware overvoltage trip at 54 V and selects 100 V rated parts, for a ratio of $54/100 = 0.54$. Ripple current heating places the core near 90 °C; with a 105 °C, 5000 h rating, the model gives $5000 \times 2^{(105-90)/10} \approx 14{,}100\ \text{h}$, which is only about 3.5 years at 4000 h per year. [Inference: estimate is based on the simplified 10-degree rule.] The design therefore adds parallel polymer capacitors and more aluminum capacitance to reduce ripple per part, lowering the core temperature to about 75 °C, which gives $5000 \times 2^{3} = 40{,}000\ \text{h}$ (10 years).
5. **Ceramic capacitors**: 100 V X7R parts in the 48 V domain; with DC bias they retain about 60% of nominal capacitance at 58 V, so nominal capacitance is increased to meet the filtering requirement at the biased value, and flex-crack-resistant (soft termination) parts are used near board edges.
6. **Connectors**: power connector rated 30 A at 20 °C rise, derated for the 75 °C ambient and high contact density to about 18 A; the 15 A continuous load gives a ratio of 0.83, so a larger connector family or parallel contacts is selected to bring the ratio under 0.7.
7. **Solder fatigue**: large QFN power package and inductors on FR-4 checked with a Coffin-Manson model using $q = 2.5$ [Inference] against a 3650-cycle life requirement; thermal cycling test of -40 to +105 °C (a 145 °C swing) provides an acceleration factor of $(145/60)^{2.5} \approx 9.1$, so a test of about 400 cycles targets the equivalent field life. The layout adds underfill on the largest device.
8. **Protection and diagnostics**: TVS on the bus input, hardware overcurrent and overvoltage trips, NTC sensors on the power stage with thermal foldback, and ripple/ESR monitoring on the bus for prognostics.
9. **Verification**: thermal survey in a temperature chamber at maximum ambient, full-load endurance test, HALT to determine operating and destruct margins, thermal cycling and vibration qualification, and a derating report with measured stress values for every power-path component.

**Output**: A documented stress analysis in which each power-path component meets the agreed derating policy, dominant wear-out mechanisms (electrolytic life, solder fatigue) are quantified, and verification tests are tied to the mission profile. Field life must still be confirmed by testing and field data, because real results vary with component lots, assembly quality, duty cycle, and environment.

### Common Pitfalls

- Treating datasheet maximum ratings as design targets instead of limits.
- Applying derating to 25 °C ratings rather than to the temperature-derated rating at the actual operating point.
- Using ambient temperature in place of measured case or junction temperature, ignoring enclosure self-heating.
- Ignoring DC-bias capacitance loss in ceramic capacitors and ripple-current heating in electrolytics.
- Relying on handbook MTBF numbers as a promise of field behavior instead of as a comparative tool.
- Confusing MTBF with life; MTBF says nothing about wear-out, and a part with millions of hours MTBF can still wear out in a few years.
- Focusing only on electrical stress while neglecting thermal cycling, vibration, humidity, and contamination.
- Forgetting transients: nominal stress compliance does not protect against surge, inductive kickback, or regenerative overvoltage.
- Over-derating everywhere and incurring cost and size penalties, instead of prioritizing by criticality and dominant failure mechanisms.
- Substituting second-source components without re-running stress and thermal analysis.
- Applying acceleration models outside their validity (for example a high temperature that triggers a different failure mechanism than the field one).
- Skipping field data feedback, so the derating policy never improves with experience.
- Assuming redundancy fixes reliability without considering common-cause failures.

### Tools and Standards

- **Prediction and analysis tools**: commercial reliability suites (for example Relyence, ReliaSoft, Item ToolKit, Isograph), SPICE and thermal simulators, FMEA/FTA software, Weibull analysis tools, and SISTEMA for safety-related calculations.
- **Standards and references** (verify current editions and applicability): MIL-HDBK-217F (legacy prediction), Telcordia SR-332, SN 29500, IEC 61709, IEC TR 62380, FIDES guide, IEC 61508, ISO 13849-1, IEC 62061, IEC 60300 series (dependability management), IEC 61649 (Weibull analysis), IEC 61124 (constant failure rate compliance tests), JEDEC standards (JESD22 environmental tests, JEP122 failure mechanisms, JESD47 IC qualification), AEC-Q100/Q101/Q200, IPC-9701 (solder joint reliability test), IPC-A-610 and J-STD-001 (workmanship), MIL-STD-810 (environmental), MIL-STD-883 and MIL-STD-202 (test methods), NASA EEE-INST-002, ECSS-Q-ST-30-11 (derating for space), and IEC 60068 series (environmental testing).

### Related Topics

- Thermal Design and Junction Temperature Analysis
- Worst-Case Circuit Analysis and Tolerance Stack-Up
- Failure Mode and Effects Analysis (FMEA/FMEDA)
- Highly Accelerated Life Testing and Screening
- Solder Joint Reliability and Thermomechanical Fatigue
- Electrolytic Capacitor Life Modeling
- Functional Safety Hardware Metrics and PFH Calculation
- Prognostics and Health Management for Drives and Power Electronics
- Component Obsolescence and Supply-Chain Quality
- Field Failure Analysis and FRACAS