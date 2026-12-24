## Transformers and DC Power Supplies


### Overview

A Programmable Logic Controller (PLC) installation takes energy from the plant's AC distribution system and converts it into the voltages that control equipment needs. **Transformers** change AC voltage levels and provide electrical isolation. **DC power supplies** convert AC into regulated direct current, most commonly 24 VDC, which powers PLC CPUs, I/O modules, sensors, solenoid valves, HMIs, and network devices. Together they form the power conversion chain of nearly every control panel.

A brief refresher on the underlying quantities: **voltage** ($V$) is the electrical potential difference, **current** ($I$) is the flow of charge, **RMS (Root Mean Square)** is the DC-equivalent heating value of an AC waveform, **real power** ($P$, watts) is power converted to work or heat, **apparent power** ($S$, VA) is RMS voltage times RMS current, and **power factor** ($PF = P/S$) is the ratio of real to apparent power. **Inductance** is the property of a coil that opposes changes in current, and **capacitance** is the property that opposes changes in voltage.

**Key Points**

- A **transformer** transfers AC energy between windings by magnetic coupling. It does not work with steady DC.
- The **turns ratio** sets the voltage ratio. Current transforms inversely, and an ideal transformer conserves power.
- Transformers are rated in **VA or kVA**, not watts, because heating depends on current and voltage regardless of power factor.
- **Isolation transformers** provide galvanic separation. **Autotransformers** share a winding and do not isolate.
- **Control power transformers (CPTs)** have high inrush and regulation considerations when feeding contactor coils.
- A **DC power supply** converts AC to DC through transformation, rectification, filtering, and regulation.
- **Switched-mode power supplies (SMPS)** dominate modern control panels because they are efficient, compact, and accept wide input ranges. **Linear supplies** are simple and low-noise but less efficient.
- Supply sizing must consider load current, margin, inrush, temperature derating, redundancy, and upstream protection.
- Ratings, inrush values, derating curves, and protection behavior vary by manufacturer and model. Always confirm against datasheets and local codes.

---

### Transformer Fundamentals

#### Operating Principle

A transformer has two or more windings on a common magnetic core. An alternating current in the **primary** winding produces an alternating magnetic flux in the core. That flux links the **secondary** winding and induces a voltage in it (Faraday's Law of electromagnetic induction).

The induced voltage in a winding of $N$ turns is:

$$v = N \frac{d\Phi}{dt}$$

Where $\Phi$ is the magnetic flux. Because the same flux links both windings in an ideal transformer, the voltage per turn is the same in each.

Only a changing flux induces voltage, so a transformer operates on AC (or pulsating DC) and does not transfer steady DC. Applying DC to a primary winding can draw current limited only by winding resistance and can overheat or destroy the transformer.

#### Ideal Transformer Relationships

$$\frac{V_s}{V_p} = \frac{N_s}{N_p} = a_s \qquad \frac{I_s}{I_p} = \frac{N_p}{N_s}$$



$$S_p = V_p I_p = V_s I_s = S_s \quad \text{(ideal, lossless)}$$

Where subscripts $p$ and $s$ denote primary and secondary.

| Transformer Type | Turns Relationship | Voltage Result |
| --- | --- | --- |
| Step-down | $N_s < N_p$ | Secondary voltage lower than primary |
| Step-up | $N_s > N_p$ | Secondary voltage higher than primary |
| Isolation (1:1) | $N_s = N_p$ | Same voltage, galvanic isolation |

#### Reflected Impedance

A load impedance $Z_L$ on the secondary appears at the primary as:

$$Z_{in} = Z_L\left(\frac{N_p}{N_s}\right)^2$$

This relationship explains how transformers match loads and why a short circuit on the secondary reflects as a heavy load on the primary.

#### Transformer Construction Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 320" width="600" height="320" role="img" aria-label="Two-winding transformer with core, primary winding, and secondary winding">
<title>Two-Winding Transformer (svg_diagram)</title>
<rect x="0" y="0" width="600" height="320" fill="#ffffff" />
<text x="300" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Two-Winding Transformer (svg_diagram)</text>
<rect x="190" y="70" width="220" height="190" fill="none" stroke="#555555" stroke-width="14" />
<rect x="204" y="84" width="192" height="162" fill="#ffffff" stroke="none" />
<polyline points="190,100 170,110 210,122 170,134 210,146 170,158 210,170 170,182 210,194 190,204" fill="none" stroke="#c0392b" stroke-width="3" />
<polyline points="410,110 430,120 390,132 430,144 390,156 430,168 390,180 430,192 410,200" fill="none" stroke="#1f4e9c" stroke-width="3" />
<line x1="190" y1="100" x2="100" y2="100" stroke="#222222" stroke-width="2.5" />
<line x1="190" y1="204" x2="100" y2="204" stroke="#222222" stroke-width="2.5" />
<line x1="410" y1="110" x2="500" y2="110" stroke="#222222" stroke-width="2.5" />
<line x1="410" y1="200" x2="500" y2="200" stroke="#222222" stroke-width="2.5" />
<text x="95" y="150" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#c0392b">Primary: N_p, V_p</text>
<text x="505" y="160" font-family="Arial, sans-serif" font-size="13" fill="#1f4e9c">Secondary: N_s, V_s</text>
<text x="300" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Laminated iron core</text>
<text x="300" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Shared magnetic flux Φ</text>
<text x="300" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">V_s / V_p = N_s / N_p (ideal)</text>
</svg>

#### Core and Winding Materials

| Component | Typical Material | Purpose |
| --- | --- | --- |
| Core | Laminated silicon steel; ferrite for high-frequency units | Provides a low-reluctance magnetic path; lamination reduces eddy-current loss |
| Windings | Copper or aluminum | Carry current; resistance sets copper loss |
| Insulation | Varnish, enamel, paper, resin | Separates turns and windings; temperature class sets maximum operating temperature |
| Enclosure or encapsulation | Open frame, ventilated, or potted | Protection and heat dissipation |

#### Real Transformer Losses

| Loss Type | Cause | Behavior |
| --- | --- | --- |
| Copper (winding) loss | $I^2 R$ in the windings | Rises with load current squared |
| Core (iron) loss: hysteresis | Magnetic domain reversal each cycle | Roughly constant with voltage and frequency; present even at no load |
| Core loss: eddy current | Circulating currents in the core | Reduced by lamination; rises with frequency squared |
| Stray and leakage losses | Leakage flux in structure and conductors | Rise with load and with harmonic content |

Efficiency is:

$$\eta = \frac{P_{out}}{P_{out} + P_{cu} + P_{core}} \times 100\%$$

Small control transformers typically have lower efficiency than large power transformers. Exact values vary by design.

#### Voltage Regulation

When load increases, the secondary terminal voltage drops because of winding resistance and leakage reactance. Voltage regulation is:

$$VR = \frac{V_{NL} - V_{FL}}{V_{FL}} \times 100\%$$

Where $V_{NL}$ is the no-load secondary voltage and $V_{FL}$ is the full-load secondary voltage. Small control transformers can show noticeable regulation, so the secondary voltage at no load may be higher than the nameplate value.

---

### Transformer Ratings and Selection

#### Why VA, Not Watts

A transformer's heating depends on the current it carries and the voltage across it, regardless of the load's power factor. Therefore it is rated by apparent power in VA or kVA:

$$S = V_s \times I_s \quad \text{(single phase)} \qquad S = \sqrt{3} \times V_L \times I_L \quad \text{(three phase)}$$

#### Common Nameplate Data

| Item | Meaning |
| --- | --- |
| kVA or VA rating | Continuous apparent power capacity |
| Primary voltage(s) and taps | Input voltage rating and available tap settings |
| Secondary voltage(s) | Output voltage(s) |
| Frequency | 50 Hz, 60 Hz, or dual |
| Impedance (%Z) | Per-unit series impedance; determines regulation and short-circuit current |
| Insulation class and temperature rise | Thermal limits of the insulation system |
| Winding connections (for three-phase) | Wye, delta, or other, with vector group |
| Enclosure rating | Environmental protection (for example IP or NEMA ratings) |

#### Sizing a Control Power Transformer

A control power transformer (CPT) feeds contactor coils, relays, pilot lights, and often a 24 VDC supply. Its sizing should account for the continuous load and the inrush when several contactor coils energize.

Steps:

1. Sum the **sealed (holding)** VA of all loads that are energized continuously.
2. Add the **inrush** VA of the contactors that may pull in at the same time. Inrush VA of AC coils is commonly several times the sealed VA.
3. Check that the secondary voltage stays above the minimum pull-in voltage during inrush (a common contactor requirement is around 85% of the nominal coil voltage, which should be verified on the contactor datasheet).
4. Select the next standard size with margin and verify primary and secondary protection.

**Example**

A control panel with a 120 VAC secondary has these loads: PLC supply and 24 VDC converter drawing 150 VA, pilot lights totaling 20 VA, and three contactors, each with a sealed rating of 8 VA and an inrush rating of 80 VA. Estimate the required transformer size, assuming two contactors may pull in simultaneously while the others are already sealed.

Continuous load:

$$S_{cont} = 150 + 20 + 3 \times 8 = 194\ \text{VA}$$

Inrush condition (two contactors pulling in, one sealed):

$$S_{inrush} = 150 + 20 + 2 \times 80 + 1 \times 8 = 338\ \text{VA}$$

**Output**

| Condition | Apparent Power |
| --- | --- |
| Continuous load | 194 VA |
| Inrush condition | 338 VA |

A 250 VA transformer meets the continuous requirement but may not hold voltage adequately during the 338 VA inrush, depending on its regulation. A 300 to 500 VA unit would typically be considered, and the final choice follows the transformer's inrush and regulation data and the contactors' minimum pull-in voltage.

#### Primary and Secondary Protection

| Protection Item | Purpose |
| --- | --- |
| Primary fuse or breaker | Protects the transformer and its supply conductors against short circuits and overloads; must tolerate magnetizing inrush |
| Secondary fuse or breaker | Protects secondary conductors and loads; local code often sets maximum ratings based on transformer size |
| Surge protection | Limits transients from the supply |
| Grounding of secondary | Bonds one secondary conductor (or the center tap) to ground as local code requires, to establish a reference |

Protection ratings, fusing limits, and grounding rules are defined by local electrical codes and vary by region.

#### Transformer Inrush

On energization, a transformer can draw a short-duration magnetizing inrush current many times its rated current, depending on the switching angle and residual core flux. The inrush has strong even-harmonic content and decays over several cycles. Time-delay fuses or breakers with suitable trip curves are used so that this inrush does not cause nuisance trips. Values vary by transformer design and are given in manufacturer data.

---

### Types of Transformers in Automation

| Type | Description | Typical Use in PLC Systems |
| --- | --- | --- |
| Control power transformer (CPT) | Step-down, single phase, with taps and often fuse blocks | Supplies 120 VAC or 230 VAC control circuits and 24 VDC supplies |
| Isolation transformer | 1:1 or other ratio with separate windings and often an electrostatic shield between them | Separates equipment from supply, reduces common-mode noise, creates a separately derived system |
| Step-down distribution transformer | Three-phase, for example 480 V to 208/120 V | Provides panel power from higher-voltage industrial supply |
| Autotransformer | Single winding with taps; no isolation | Voltage adjustment where isolation is not needed; reduced-voltage motor starting |
| Variable autotransformer (variac) | Adjustable tap | Test and adjustment |
| Current transformer (CT) | Primary conductor passes through a core; secondary delivers a scaled current (commonly 1 A or 5 A) | Current measurement for meters, protection relays, and PLC analog inputs |
| Potential (voltage) transformer (PT or VT) | High-accuracy step-down for measurement | Voltage measurement on medium and high voltage |
| Pulse and signal transformer | Small, high-frequency | Digital isolation, gate drive, communications |
| Toroidal transformer | Doughnut-shaped core | Compact, low-leakage-flux power transformers |
| Constant-voltage (ferroresonant) transformer | Uses resonance for output regulation | Voltage stabilization of sensitive loads |

#### Isolation and Separately Derived Systems

An isolation transformer has no direct electrical connection between primary and secondary. Benefits include:

- Reduction of common-mode noise when an electrostatic shield is fitted.
- Limiting fault current paths between circuits.
- Creating a new grounding reference at the secondary.
- Personnel safety when the secondary is ungrounded or isolated, in suitable applications.

Isolation does not eliminate differential-mode noise or harmonics. Grounding and bonding of a separately derived system follow local code.

#### Autotransformers

An autotransformer uses a single winding with a tap. Part of the winding is common to input and output. It is smaller and more efficient than a two-winding transformer of the same rating, but it does not isolate, so a fault on the high side can place high voltage on the low side. Autotransformers are suited to modest voltage ratios.

$$\frac{V_s}{V_p} = \frac{N_s}{N_p} \quad \text{(same turns relationship, shared winding)}$$

#### Current Transformers (CTs)

A CT presents a very low impedance to the circuit it monitors and its secondary must **never be left open-circuited while the primary carries current**. An open secondary can develop dangerous high voltage and damage the CT. Use a shorting block or a burden resistor to maintain a closed circuit.

$$I_s = I_p \times \frac{N_p}{N_s}$$

For example, a 100:5 CT outputs 5 A when the primary carries 100 A.

| CT Output Type | Notes |
| --- | --- |
| 1 A or 5 A secondary | Requires an appropriate meter or PLC module input with low burden |
| Voltage-output (for example 0.333 V or 4-20 mA) | Contains an internal burden or conditioning; wired like an analog signal |
| Split-core | Clamps around a conductor without disconnecting it; typically slightly less accurate |

#### Three-Phase Transformer Connections

| Connection (Primary-Secondary) | Notes |
| --- | --- |
| Delta-Wye | Common step-down; provides a neutral on the secondary; blocks triplen harmonic currents from reaching the primary line |
| Wye-Wye | Needs care with neutral and third-harmonic treatment |
| Delta-Delta | No neutral; tolerates loss of one winding (open-delta operation at reduced capacity) |
| Zig-zag | Used for grounding and harmonic mitigation |

Line and phase relationships for wye and delta are:

| Configuration | Voltage | Current |
| --- | --- | --- |
| Wye | $V_L = \sqrt{3}\,V_{ph}$ | $I_L = I_{ph}$ |
| Delta | $V_L = V_{ph}$ | $I_L = \sqrt{3}\,I_{ph}$ |

**Example**

A three-phase delta-wye transformer is rated 75 kVA, 480 V primary and 208 V secondary. Find the rated primary and secondary line currents.

$$I_{p} = \frac{75{,}000}{\sqrt{3} \times 480} = \frac{75{,}000}{831.4} \approx 90.2\ \text{A}$$



$$I_{s} = \frac{75{,}000}{\sqrt{3} \times 208} = \frac{75{,}000}{360.3} \approx 208.2\ \text{A}$$

**Output**

| Side | Voltage | Rated Line Current |
| --- | --- | --- |
| Primary | 480 V | about 90.2 A |
| Secondary | 208 V | about 208.2 A |

The secondary line-to-neutral voltage is about $208/\sqrt{3} \approx 120\ \text{V}$.

---

### Worked Transformer Examples

#### Example 1: Turns Ratio and Currents

**Example**

A single-phase transformer has 960 primary turns and 240 secondary turns. The primary is connected to 480 VAC, and the secondary supplies a 2 kVA load. Find the secondary voltage and the primary and secondary currents (ideal).

$$V_s = V_p \times \frac{N_s}{N_p} = 480 \times \frac{240}{960} = 120\ \text{V}$$



$$I_s = \frac{2000}{120} \approx 16.67\ \text{A} \qquad I_p = \frac{2000}{480} \approx 4.17\ \text{A}$$

**Output**

| Quantity | Value |
| --- | --- |
| Secondary voltage | 120 V |
| Secondary current | about 16.67 A |
| Primary current | about 4.17 A |

#### Example 2: Transformer Efficiency

**Example**

A 1 kVA control transformer delivers 800 W at full load with a copper loss of 30 W and a core loss of 15 W. Find the efficiency.

$$\eta = \frac{800}{800 + 30 + 15} \times 100\% \approx 94.7\%$$

**Output**

The efficiency is about 94.7% at this load. Core loss is fixed even at no load, so efficiency falls at light load.

#### Example 3: Short-Circuit Current from Percent Impedance

**Example**

A 500 VA, 480-to-120 V transformer has a 4% impedance. Estimate the maximum secondary short-circuit current, assuming an infinite (stiff) source.

Rated secondary current:

$$I_{rated} = \frac{500}{120} \approx 4.17\ \text{A}$$

Short-circuit current:

$$I_{sc} \approx \frac{I_{rated}}{Z_{pu}} = \frac{4.17}{0.04} \approx 104\ \text{A}$$

**Output**

The estimated secondary fault current is about 104 A. Small transformers have relatively high impedance, which limits fault current, but protection must still be selected to clear faults quickly. Actual values depend on source impedance and the transformer's tested impedance.

#### Example 4: CT Scaling in a PLC Program

**Example**

A 200:5 CT feeds a transducer that outputs 4-20 mA for 0 to 5 A on the CT secondary. A PLC analog input reads 12 mA. Find the primary current.

Secondary current:

$$I_s = 0 + \frac{12 - 4}{16} \times 5 = 2.5\ \text{A}$$

Primary current:

$$I_p = 2.5 \times \frac{200}{5} = 100\ \text{A}$$

**Output**

The motor feeder carries about 100 A.

```iecst
FUNCTION_BLOCK FB_CT_Scale
VAR_INPUT
    Signal_mA   : REAL;          // transducer output, 4-20 mA
    CT_Primary  : REAL := 200.0; // CT primary rating, amperes
    CT_Secondary: REAL := 5.0;   // CT secondary rating, amperes
END_VAR
VAR_OUTPUT
    I_Primary_A : REAL;
    SignalFault : BOOL;
END_VAR
VAR
    I_Sec : REAL;
END_VAR

// Signal out of range indicates a wiring or transducer fault
SignalFault := (Signal_mA < 3.8) OR (Signal_mA > 20.5);

// Linear conversion of 4-20 mA to 0-CT_Secondary amperes
I_Sec := ((Signal_mA - 4.0) / 16.0) * CT_Secondary;

// Reflect to the primary conductor
I_Primary_A := I_Sec * (CT_Primary / CT_Secondary);
END_FUNCTION_BLOCK
```

The 3.8 mA and 20.5 mA fault thresholds follow a common convention, and project requirements and manufacturer data set the final values.

---

### DC Power Supply Fundamentals

#### Purpose and Functional Stages

A DC power supply converts AC mains into a stable DC output. The classical stages are:

| Stage | Function |
| --- | --- |
| Input protection and filter | Fuse, surge suppression, and EMI filter |
| Transformation | Scales voltage and provides isolation (a 50/60 Hz transformer in linear supplies, a high-frequency transformer in switched-mode supplies) |
| Rectification | Converts AC to pulsating DC using diodes |
| Filtering | Capacitors (and inductors) smooth the pulsating DC |
| Regulation | Holds the output voltage constant over load and input variations |
| Output protection | Overcurrent, short-circuit, overvoltage, and thermal protection |

#### Linear Power Supply Chain

```mermaid
flowchart LR
    A["AC mains"] --> B["Fuse and input protection"]
    B --> C["50/60 Hz step-down transformer"]
    C --> D["Rectifier: diode bridge"]
    D --> E["Bulk filter capacitor"]
    E --> F["Linear regulator: series pass element"]
    F --> G["Regulated DC output"]
    G -. "feedback" .-> F
```

#### Rectification

| Rectifier Type | Operation | Output (before filtering) |
| --- | --- | --- |
| Half-wave | One diode conducts on one half-cycle only | Pulses at line frequency; average about $0.318\,V_{peak}$ |
| Full-wave center-tap | Two diodes with a center-tapped transformer | Pulses at twice line frequency; average about $0.637\,V_{peak}$ |
| Full-wave bridge | Four diodes; no center tap needed | Pulses at twice line frequency; average about $0.637\,V_{peak}$ |
| Three-phase bridge | Six diodes | Six pulses per cycle; low ripple |

For a bridge rectifier, the peak DC voltage after a filter capacitor is approximately:

$$V_{DC,peak} \approx V_{s,RMS}\sqrt{2} - 2V_{diode}$$

Where $V_{diode}$ is about 0.7 V for silicon diodes (higher for high-current devices at full load).

**Example**

A transformer secondary of 18 VAC RMS feeds a bridge rectifier with a smoothing capacitor. Estimate the unloaded DC voltage.

$$V_{DC} \approx 18 \times 1.414 - 2 \times 0.7 = 25.45 - 1.4 \approx 24.05\ \text{V}$$

**Output**

The unloaded DC level is about 24 V, and it falls under load as the capacitor discharges between peaks. A regulator is needed for a constant output.

#### Filtering and Ripple

A capacitor charges at each voltage peak and supplies the load between peaks. For a full-wave rectifier the approximate peak-to-peak ripple voltage is:

$$V_{ripple} \approx \frac{I_{load}}{2 f C}$$

Where $f$ is the AC line frequency, $C$ is the filter capacitance, and $I_{load}$ is the DC load current. The approximation assumes constant load current and small ripple.

**Example**

A full-wave rectified 50 Hz supply feeds a 2 A load through a 4,700 $\mu$F filter capacitor. Estimate the ripple.

$$V_{ripple} \approx \frac{2}{2 \times 50 \times 4700 \times 10^{-6}} = \frac{2}{0.47} \approx 4.26\ \text{V peak-to-peak}$$

**Output**

The ripple is about 4.3 V peak-to-peak, which is large. A linear regulator after the capacitor removes most of it, but the unregulated voltage must stay above the regulator's minimum input (dropout) at the ripple minimum.

#### Regulation

| Metric | Definition |
| --- | --- |
| Line regulation | Change in output voltage for a change in input voltage |
| Load regulation | Change in output voltage for a change in load current |
| Ripple and noise | Residual AC component and high-frequency noise on the output (often given peak-to-peak over a bandwidth) |
| Transient response | Output deviation and recovery time after a load step |
| Efficiency | $\eta = P_{out}/P_{in}$ |

---

### Linear vs Switched-Mode Power Supplies

#### Switched-Mode Power Supply (SMPS) Architecture

```mermaid
flowchart LR
    A["AC mains input"] --> B["Input fuse, EMI filter, inrush limiter"]
    B --> C["Rectifier and bulk capacitor: high-voltage DC"]
    C --> D["Power factor correction stage (some models)"]
    D --> E["High-frequency switching stage: MOSFET chopper"]
    E --> F["High-frequency isolation transformer"]
    F --> G["Output rectifier and LC filter"]
    G --> H["Regulated 24 VDC output"]
    H -. "optocoupler or isolated feedback" .-> I["PWM controller"]
    I --> E
```

In an SMPS, the incoming AC is rectified and filtered directly, with no 50/60 Hz transformer. A transistor then chops the high-voltage DC at tens to hundreds of kilohertz, which allows a very small transformer. The output is rectified again, filtered, and regulated by adjusting the **duty cycle** of the switch through feedback.

For a simple buck-type step-down stage, the ideal output voltage is:

$$V_{out} = D \times V_{in}$$

Where $D$ is the duty cycle (0 to 1). Isolated converter topologies (flyback, forward, half-bridge, and others) include the transformer turns ratio in the relationship and vary by design.

#### Comparison

| Property | Linear Supply | Switched-Mode Supply |
| --- | --- | --- |
| Size and weight | Large and heavy (50/60 Hz transformer) | Compact and light |
| Efficiency | Typically low (often 40 to 60%, depends on input-output difference) | Typically high (commonly in the high 80s to mid 90s percent, depends on model and load) |
| Heat dissipation | High | Low |
| Output noise | Very low | Higher switching noise and ripple; filtered in good designs |
| EMI generation | Low | Higher; requires filtering |
| Input range | Often fixed or narrow | Often wide (for example 100 to 240 VAC, model dependent) |
| Hold-up time | Depends on capacitors | Provided by bulk capacitors; datasheet gives ride-through time |
| Complexity and cost | Simple; cost rises with power | More complex; cost-effective at moderate to high power |
| Typical use | Sensitive analog and measurement circuits, small supplies | PLC panels, I/O, general industrial control |

The efficiency of a linear regulator is approximately $V_{out}/V_{in}$, because the voltage difference is burned as heat in the pass element.

**Example**

A linear regulator drops 28 V to 24 V at 2 A. Find the power dissipated in the regulator.

$$P_{diss} = (V_{in} - V_{out}) \times I = (28 - 24) \times 2 = 8\ \text{W}$$

**Output**

The regulator dissipates 8 W as heat, and efficiency is about $24/28 \approx 85.7\%$ in this specific case. Linear regulators with larger input-output differences are much less efficient.

#### Common Switching Topologies

| Topology | Isolation | Typical Power Range | Notes |
| --- | --- | --- | --- |
| Buck | No | Low to moderate | Step-down DC-DC |
| Boost | No | Low to moderate | Step-up DC-DC |
| Buck-boost | No | Low to moderate | Steps up or down |
| Flyback | Yes | Low (up to roughly 100 to 150 W) | Simple and low cost; common in small DIN-rail units |
| Forward | Yes | Moderate | Higher efficiency at moderate power |
| Half-bridge and full-bridge | Yes | Moderate to high | Used for larger DIN-rail and panel supplies |
| Resonant (LLC) | Yes | Moderate to high | High efficiency, lower switching losses |

Power ranges are indicative only and vary by manufacturer.

---

### DC Power Supply Specifications

#### Key Datasheet Parameters

| Parameter | Meaning | What to Check |
| --- | --- | --- |
| Input voltage range | Allowed AC (or DC) input | Matches site voltage and tolerance; single-phase or three-phase input |
| Input current and inrush | Steady and start-up current | Upstream breaker selection |
| Power factor and harmonics | Input current quality | Active PFC versus passive; effect on panel and generator loading |
| Output voltage and adjustment | Nominal DC output and trim range | 24 VDC with adjustable range (commonly around 22.5 to 28.5 V, model dependent) |
| Rated output current | Continuous load capacity | Meets total load with margin |
| Peak or boost current | Short-term overload capability | Useful for motor starts and capacitive loads |
| Efficiency | Output power divided by input power | Heat load in the cabinet |
| Ripple and noise | Output AC content | Sensitivity of analog and communication circuits |
| Hold-up time | Output ride-through after mains loss | Compare against plant voltage dips |
| Temperature derating | Reduction of output power at high ambient temperature | Cabinet temperature and mounting orientation |
| Overload and short-circuit behavior | Constant-current, hiccup, or foldback mode | Whether protection resets automatically and how it interacts with fusing |
| Isolation and safety class | Input-output insulation | Safety extra-low voltage (SELV or PELV) classification |
| Protection features | Overvoltage, over-temperature, input fuse | Alarm and monitoring options |
| Status signaling | DC-OK relay or transistor contact, LED | Connect to a PLC input for monitoring |
| Approvals | Safety and EMC approvals | Local regulatory requirements |

#### Overload Behavior Modes

| Mode | Behavior | Practical Effect |
| --- | --- | --- |
| Constant current | Output current is held at a limit while voltage falls | Good for selective tripping of breakers only if the limit is high enough |
| Hiccup | Supply turns off and retries periodically | Low average heating; supply cycles until the fault is cleared |
| Foldback | Current limit falls as output voltage falls | Reduces dissipation, but may not start loads with high start-up current |
| Power boost | Allows 150% or more of rated current for a short time | Helps trip downstream protective devices and start capacitive loads |

#### SELV and PELV

Many 24 VDC panel supplies are designed to deliver safety extra-low voltage (SELV) or protective extra-low voltage (PELV), meaning the output is reliably separated from hazardous voltages. In PELV systems, the output is grounded for functional reasons. Compliance depends on both the supply and the wiring. Definitions are set by safety standards, which vary by region.

---

### Sizing and Selecting a 24 VDC Supply

#### Procedure

1. List all 24 VDC loads and their continuous currents (PLC CPU and modules, sensors, solenoids, relays, HMIs, network devices).
2. Add the loads for the worst-case simultaneous operation.
3. Apply a design margin (a common practice is 20 to 30%, and extra for planned expansion).
4. Consider inrush and start-up currents of capacitive and motor-like loads.
5. Apply temperature derating based on the cabinet's maximum ambient temperature.
6. Select the next standard rating and confirm the overload behavior with the protective devices.
7. Check the AC input current and select upstream protection and conductors.

#### Worked Example: Supply Sizing

**Example**

A panel has these 24 VDC loads:

| Load | Quantity | Current Each (A) | Total (A) |
| --- | --- | --- | --- |
| PLC CPU and backplane | 1 | 0.80 | 0.80 |
| Digital input modules (field side) | 4 | 0.05 | 0.20 |
| Digital output modules (logic side) | 4 | 0.06 | 0.24 |
| Proximity sensors | 24 | 0.05 | 1.20 |
| Solenoid valves (worst-case simultaneous) | 8 | 0.25 | 2.00 |
| Interposing relay coils | 6 | 0.03 | 0.18 |
| HMI | 1 | 0.60 | 0.60 |
| Ethernet switch | 1 | 0.20 | 0.20 |
| **Total** |  |  | **5.42** |

Apply a 25% margin:

$$I_{req} = 5.42 \times 1.25 \approx 6.78\ \text{A}$$

If the cabinet runs hot and the supply derates to 80% of rated output at the highest ambient temperature (derating curve taken from the datasheet):

$$I_{rated,min} = \frac{6.78}{0.80} \approx 8.5\ \text{A}$$

A 10 A, 24 VDC supply would be selected.

Estimated AC input current at 230 VAC, with 92% efficiency and a power factor of 0.95 (assumed), at the actual 5.42 A load:

$$P_{out} = 24 \times 5.42 = 130.1\ \text{W}$$



$$P_{in} = \frac{130.1}{0.92} \approx 141.4\ \text{W}$$



$$I_{in} = \frac{141.4}{230 \times 0.95} \approx 0.65\ \text{A}$$

Heat released inside the supply:

$$P_{heat} = P_{in} - P_{out} \approx 141.4 - 130.1 = 11.3\ \text{W}$$

**Output**

| Item | Value |
| --- | --- |
| Recommended supply | 24 VDC, 10 A |
| AC input current at actual load | about 0.65 A |
| Supply heat at actual load | about 11.3 W |

The inrush current at power-up, which is specified on the datasheet, usually matters more than steady input current when choosing the upstream breaker.

#### Derating

Most supplies reduce their allowed output power as the ambient temperature rises above a threshold, and some also derate at low input voltage and at altitude. Mounting orientation and spacing from neighboring devices affect cooling. All of these are specified in the datasheet.

| Condition | Typical Effect |
| --- | --- |
| High ambient temperature | Output power derated above a threshold |
| Low input voltage | Output power derated near the lower end of the input range |
| High altitude | Reduced convective cooling; lower allowed ambient temperature |
| Restricted airflow or wrong orientation | Higher internal temperature; reduced capacity |

---

### Redundancy and Protection of DC Systems

#### Redundant Supplies

For critical systems, two supplies are connected in parallel through a **redundancy module** (diode or MOSFET OR-ing module) so that a failure of one supply does not interrupt the load. Each supply should be able to carry the full load alone (N+1 redundancy), and the redundancy module prevents a failed supply from loading the other.

```mermaid
flowchart LR
    A["AC feed A"] --> B["24 VDC supply 1"]
    C["AC feed B (ideally a separate source)"] --> D["24 VDC supply 2"]
    B --> E["Redundancy module: OR-ing diodes or MOSFETs"]
    D --> E
    E --> F["24 VDC distribution"]
    F --> G["Electronic circuit protectors or fused branches"]
    G --> H["PLC, I/O, sensors, valves"]
    E -. "status contact" .-> I["PLC input: redundancy and DC-OK monitoring"]
```

Do not parallel two supplies directly without a redundancy module unless the manufacturer explicitly supports parallel operation, because current sharing and fault behavior can be poor.

#### Branch Protection

| Device | Description | Notes |
| --- | --- | --- |
| Fuse | Opens on overcurrent; inexpensive | Must be rated for DC voltage and interrupting capacity |
| DC-rated miniature circuit breaker | Magnetic or thermal-magnetic trip | AC-only breakers must not be assumed suitable for DC |
| Electronic circuit protector (ECP) | Per-channel current limiting and trip, often with status signaling | Limits current without collapsing the whole 24 V rail; allows selective protection |
| Self-resetting polymer fuse | Resistance rises with temperature | Small loads and electronics |

#### Selective Protection

A short circuit on one branch should not collapse the whole 24 VDC rail. Selective protection requires that the supply can deliver enough current to trip the branch device quickly. Because wire resistance limits fault current on long runs, power-boost or high-current-limit supplies and electronic circuit protectors are used to maintain selectivity. Verify the trip time and the wire length limits from the device datasheets.

#### Buffer and Backup

| Device | Function |
| --- | --- |
| Buffer module with capacitors or batteries | Extends output ride-through during mains loss for controlled shutdown |
| UPS (AC) | Provides AC backup to the whole panel supply input |
| DC UPS with battery | Provides 24 VDC backup directly, often with battery monitoring |
| Capacitor-based hold-up | Short ride-through only (milliseconds to seconds, depending on size) |

---

### Voltage Drop, Wiring, and Distribution

24 VDC carries high current for a given power, so wire resistance matters. Voltage drop for a two-conductor run:

$$V_{drop} = I \times R_{loop} = I \times \rho \times \frac{2L}{A}$$

Where $L$ is the one-way length and $A$ is the conductor cross-section.

**Example**

A 24 VDC valve island draws 4 A through a 15 m run (one way) of 1.5 mm² copper. Find the voltage drop and the delivered voltage. Use $\rho = 1.72 \times 10^{-8}\ \Omega\cdot\text{m}$.

$$R_{loop} = 1.72 \times 10^{-8} \times \frac{2 \times 15}{1.5 \times 10^{-6}} = 0.344\ \Omega$$



$$V_{drop} = 4 \times 0.344 \approx 1.38\ \text{V}$$



$$V_{load} = 24 - 1.38 = 22.62\ \text{V}$$

**Output**

The delivered voltage is about 22.6 V, a drop of about 5.7%. Many devices tolerate roughly 20.4 to 28.8 V (24 V −15% / +20%), but the exact range comes from each device's datasheet. Output voltage can also be trimmed upward on supplies with an adjustment potentiometer to compensate for drop, within the devices' maximum ratings.

#### Distribution Practices

| Practice | Rationale |
| --- | --- |
| Use a common 0 V (return) bus bar and a +24 V distribution rail | Clean, serviceable distribution |
| Use separate supplies or isolated branches for analog, communication, and noisy loads when needed | Limits noise coupling between loads |
| Keep inductive loads (valves, contactors) on a separate branch from sensitive electronics where possible | Reduces transient coupling |
| Place suppression (flyback diodes) across DC inductive loads | Protects outputs and reduces noise |
| Size conductors for the circuit protection rating, considering voltage drop | Prevents overheating and low voltage |
| Group loads into protected branches | Faults are isolated and diagnosis is easier |
| Label voltages and polarity clearly | Prevents wiring errors |
| Provide a status signal from each supply to the PLC | Early detection of supply loss or low voltage |

---

### Noise, Grounding, and Isolation

#### Grounding Schemes for 24 VDC Systems

| Scheme | Description | Notes |
| --- | --- | --- |
| Grounded 0 V (PELV) | The 0 V rail is bonded to protective earth at a single point | Common in many European and international installations; fault to ground of +24 V causes a short circuit that trips protection |
| Floating (ungrounded, SELV) | The DC output has no intentional connection to earth | A first ground fault does not trip protection; insulation monitoring is often used |
| Functional earth connections | Shields and EMC filters bonded to earth | Improves EMC performance |

Grounding practices differ by country, standard, and industry, so follow the applicable code and the PLC and supply manufacturers' guidance. Create only one intentional bond between the 0 V rail and earth in a given isolated system to avoid ground loops.

#### Noise Sources and Mitigation

| Noise Source | Mitigation |
| --- | --- |
| SMPS switching noise | Choose supplies with low ripple; use separate supplies for sensitive analog circuits when needed; add output filters if required |
| Inductive load switching | Flyback diodes, RC snubbers, or TVS devices at the load |
| Ground loops | Single-point grounding, isolation of signals, differential inputs |
| Coupling from AC and VFD cabling | Cable separation, shielded twisted pairs, proper shield termination |
| Voltage dips and surges at the AC input | Surge protective devices, wide-range or buffered supplies |

---

### Transformers and Power Supplies in the PLC Panel

#### Typical Panel Power Architecture

```mermaid
flowchart TD
    A["Incoming AC supply, for example 400 VAC three-phase"] --> B["Main disconnect and protection"]
    B --> C["Three-phase branch: motor starters, VFDs, heaters"]
    B --> D["Single-phase tap or control power transformer"]
    D --> E["Primary and secondary fuses"]
    E --> F["120 or 230 VAC control circuit: contactor coils, lamps, outlets"]
    E --> G["24 VDC switched-mode supply, with optional redundancy module"]
    G --> H["DC branch protection: fuses, breakers, or electronic protectors"]
    H --> I["PLC CPU and I/O"]
    H --> J["Sensors and 24 VDC solenoids"]
    H --> K["HMI and network switches"]
    G -. "DC-OK signal" .-> I
```

#### Example: Supply Monitoring in a PLC

A DC-OK contact from the supply and an analog reading of the 24 V rail provide early warning of problems.

```iecst
FUNCTION_BLOCK FB_SupplyMonitor
VAR_INPUT
    DC_OK        : BOOL;          // supply status contact (TRUE = healthy)
    Rail_V       : REAL;          // measured 24 V rail, volts
    V_WarnLow    : REAL := 22.0;  // warning threshold, configurable
    V_FaultLow   : REAL := 20.4;  // fault threshold, configurable
    V_FaultHigh  : REAL := 28.8;  // fault threshold, configurable
    DelayTime    : TIME := T#2s;  // persistence before alarming
END_VAR
VAR_OUTPUT
    WarnLow      : BOOL;
    Fault        : BOOL;
END_VAR
VAR
    tWarn   : TON;
    tFault  : TON;
    BadRail : BOOL;
END_VAR

BadRail := (Rail_V < V_FaultLow) OR (Rail_V > V_FaultHigh) OR (NOT DC_OK);

tWarn(IN := (Rail_V < V_WarnLow) AND DC_OK, PT := DelayTime);
tFault(IN := BadRail, PT := DelayTime);

WarnLow := tWarn.Q;
Fault   := tFault.Q;
END_FUNCTION_BLOCK
```

The threshold values are placeholders and should be set from the connected devices' voltage tolerances and the supply datasheet. If the PLC itself loses power during a supply failure, its own monitoring cannot report the fault, so a separate signal (for example to a different controller or an alarm device) can be used where the application needs it.

---

### Measurement and Testing

| Measurement | Method | Notes |
| --- | --- | --- |
| Transformer primary and secondary voltage | True RMS voltmeter | Measure under load as well as at no load to see regulation |
| Transformer winding resistance | Ohmmeter with power off | Compare primary and secondary values with the datasheet or a known-good unit; detects open windings |
| Transformer insulation resistance | Megohmmeter (insulation tester) | Follow the manufacturer's test voltage and acceptance values; disconnect electronics first |
| Turns ratio test | Ratio meter or low-voltage application with two voltmeters | Verifies the winding ratio and tap positions |
| No-load and load current | Clamp meter | High no-load current may indicate core or winding problems |
| DC output voltage | Digital multimeter at the load terminals | Measure at the load end to include wire drop |
| DC ripple and noise | Oscilloscope with AC coupling and a short ground lead; set the bandwidth limit per the datasheet specification | A long ground lead adds measurement noise |
| Supply load test | Resistive or electronic load with a current meter | Verify rated current, voltage regulation, and overload behavior |
| Thermal inspection | Thermal camera | Detects hot terminals, overloaded transformers, and poor cooling |
| Hold-up time | Oscilloscope capture after switching off the AC input | Compare with the datasheet |

#### Safety When Working with Transformers and Power Supplies

- **Lockout/tagout (LOTO):** Isolate and lock out the supply before working. Verify absence of voltage with a rated meter that has been checked on a known source.
- **Stored energy:** Supply bulk capacitors can retain hazardous voltage after disconnection. Follow the manufacturer's discharge time and verify with a meter.
- **Transformer back-feed:** A transformer energized from its secondary generates high voltage on its primary. Do not back-feed a transformer unless the application is designed for it.
- **CT secondaries:** Never open-circuit a CT secondary while the primary is energized. Use a shorting block before disconnecting.
- **Hot surfaces:** Transformers and supplies can run hot at rated load.
- **Qualified persons:** Work on energized or high-energy equipment should be done only by qualified personnel under local regulations.

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Transformer hums loudly | Overload, DC component, loose laminations, or overvoltage | Measure voltage and current; check for a DC offset source such as a half-wave rectified load |
| Transformer secondary voltage low under load | Overload, undersized transformer, or high regulation | Measure secondary under load; compare VA load with the rating |
| Transformer overheating | Overload, harmonic heating, blocked ventilation, shorted turns | Check current, harmonic content, and ventilation; compare no-load current with the datasheet |
| Control fuse blows at power-up | Inrush current with the wrong fuse type | Use time-delay fuses sized per the transformer and inrush data |
| Contactors chatter or fail to pull in | Secondary voltage dips during inrush; undersized CPT | Measure secondary voltage during energization; increase VA rating |
| 24 VDC supply output is dead | No AC input, blown input fuse, or supply failure | Check AC input first; check the DC-OK LED; remove loads to see if the supply starts |
| 24 VDC supply output voltage low or hiccuping | Overload or short circuit on the DC rail | Disconnect loads in groups; measure total current against the rating |
| Supply shuts down at high cabinet temperature | Insufficient derating margin, blocked ventilation | Check cabinet temperature; verify spacing and mounting; increase capacity |
| PLC resets when large loads switch | Voltage dip on the DC rail, noise coupling, shared branch | Measure rail voltage with an oscilloscope during the event; separate the branch; add buffering |
| Analog readings noisy | Switching noise from supplies, ground loops | Check shielding and grounding; use a separate or filtered supply for analog loads |
| Upstream breaker trips at power-up | Supply or transformer inrush | Check inrush data; select a breaker with a suitable trip curve; stagger power-up |
| Supply fan fails or runs noisily | Wear or dust in forced-cooled units | Replace the fan or supply per the manufacturer; clean the cabinet filters |
| Redundant supply setup does not hold load | Wrong redundancy module wiring, supply failure, or insufficient capacity of one unit | Check each supply individually under full load; verify module status |

#### Diagnostic Flow for a Dead 24 VDC Rail

```mermaid
flowchart TD
    A["24 VDC rail dead or low"] --> B{"AC input voltage present at supply terminals?"}
    B -- "No" --> C["Check upstream breaker, fuses, control transformer, and disconnect"]
    B -- "Yes" --> D{"Output voltage correct with all loads disconnected?"}
    D -- "Yes" --> E["Reconnect branches one by one to find the overloaded or shorted branch"]
    D -- "No" --> F{"Supply status LED indicates fault or protection mode?"}
    F -- "Yes" --> G["Clear the cause, power cycle, and consult the datasheet for the indicated condition"]
    F -- "No" --> H["Replace the supply after confirming input range and wiring"]
    E --> I{"Voltage low only under load?"}
    I -- "Yes" --> J["Check total current versus rating, derating, and wire voltage drop"]
    I -- "No" --> K["Check distribution wiring, terminals, and protection devices"]
```

---

### Common Mistakes

1. **Rating a transformer in watts** instead of VA, and ignoring the load's power factor and inrush.
2. **Undersizing a control power transformer** for contactor inrush, causing voltage sag and chattering.
3. **Applying DC to a transformer** or using an AC-only coil on DC.
4. **Opening a CT secondary** while the primary carries current.
5. **Choosing the wrong fuse or breaker type** for transformer or supply inrush, leading to nuisance trips.
6. **Using AC-only breakers on DC circuits.**
7. **Ignoring temperature derating** of 24 VDC supplies in warm cabinets.
8. **Sizing the supply for average load only,** ignoring simultaneous peaks and inrush.
9. **Paralleling supplies directly** without a redundancy module or manufacturer approval.
10. **Neglecting voltage drop** on long 24 VDC runs.
11. **Forgetting selective protection:** one shorted branch collapsing the whole rail.
12. **Creating multiple earth bonds on a 0 V rail,** causing ground loops.
13. **Omitting flyback diodes** on DC inductive loads, or fitting them with reversed polarity.
14. **Measuring ripple with long scope ground leads,** giving misleading noise readings.
15. **Assuming a supply with a DC-OK contact is healthy under all conditions** without verifying the threshold the contact uses.
16. **Applying power factor assumptions from resistive loads** to SMPS input current and transformer loading.

---

### Quick Reference Summary

| Item | Formula or Fact |
| --- | --- |
| Voltage ratio (ideal) | $V_s/V_p = N_s/N_p$ |
| Current ratio (ideal) | $I_s/I_p = N_p/N_s$ |
| Reflected impedance | $Z_{in} = Z_L(N_p/N_s)^2$ |
| Single-phase VA | $S = V I$ |
| Three-phase VA | $S = \sqrt{3} V_L I_L$ |
| Transformer efficiency | $\eta = P_{out}/(P_{out} + P_{cu} + P_{core})$ |
| Voltage regulation | $VR = (V_{NL} - V_{FL})/V_{FL}$ |
| Short-circuit current (stiff source) | $I_{sc} \approx I_{rated}/Z_{pu}$ |
| Bridge rectifier DC peak | $V_{DC} \approx \sqrt{2}V_{s,RMS} - 2V_{diode}$ |
| Full-wave ripple | $V_{ripple} \approx I_{load}/(2fC)$ |
| Linear regulator dissipation | $P = (V_{in} - V_{out}) I$ |
| Buck converter (ideal) | $V_{out} = D\,V_{in}$ |
| Supply sizing | $I_{req} = I_{load} \times (1 + \text{margin})$, then apply derating |
| DC voltage drop | $V_{drop} = I \rho (2L)/A$ |
| CT ratio | $I_s = I_p (N_p/N_s)$ |
| Wye relationships | $V_L = \sqrt{3}V_{ph}$, $I_L = I_{ph}$ |
| Delta relationships | $V_L = V_{ph}$, $I_L = \sqrt{3}I_{ph}$ |
| Transformer works on | AC only (changing flux) |
| CT rule | Never open the secondary under load |

**Conclusion**

Transformers and DC power supplies convert and condition the energy that a PLC system needs. Transformers step voltage up or down, isolate circuits, and scale currents for measurement, and they are rated in VA because heating depends on current and voltage rather than on real power. Control power transformers must be sized for contactor inrush as well as continuous load. DC power supplies, predominantly switched-mode units delivering 24 VDC, rectify, filter, and regulate AC into stable power for PLC logic, I/O, sensors, and actuators. Reliable installations size supplies with margin and temperature derating, select protection that matches inrush and overload behavior, use selective branch protection, consider redundancy and buffering for critical loads, limit voltage drop, and manage grounding and noise carefully. Ratings, inrush levels, derating curves, and protection behavior vary by manufacturer and model, so always confirm designs against datasheets, local electrical codes, and applicable safety standards.

**Related Topics**

- Control Power Transformer Sizing and Protection
- Three-Phase Transformer Connections and Grounding Systems
- Current Transformers and Power Metering
- Switched-Mode Power Supply Selection, Derating, and Redundancy
- DC Branch Protection and Electronic Circuit Protectors
- 24 VDC Distribution, Grounding, and PELV Systems
- UPS Systems and DC Buffer Modules
- Surge Protection and Transient Suppression
- Wire Sizing, Ampacity, and Voltage Drop Calculations
- Power Factor and Harmonics from Rectifier Loads
- Electromagnetic Compatibility, Shielding, and Grounding
- Lockout/Tagout and Capacitor Discharge Safety