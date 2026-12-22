## Inductance, Capacitance, and Reactive Loads


### Overview

Resistors convert electrical energy to heat and are the simplest circuit elements. Many components in a PLC installation are not purely resistive. Relay coils, contactor coils, solenoid valves, transformers, and motor windings store energy in magnetic fields (inductance). Filter capacitors in power supplies, cable insulation, input filters, and power factor correction banks store energy in electric fields (capacitance). Circuits containing these elements are called **reactive** because they react to changes in voltage and current rather than simply dissipating energy.

A brief refresher on the underlying quantities: **voltage** ($V$, volts) is electrical potential difference, **current** ($I$, amperes) is the flow of charge, **resistance** ($R$, ohms) is opposition to current that dissipates energy as heat, **RMS (Root Mean Square)** is the DC-equivalent heating value of an AC waveform, **real power** ($P$, watts) is power converted to work or heat, **apparent power** ($S$, VA) is RMS voltage times RMS current, and **power factor** ($PF = P/S$) is the ratio of real to apparent power.

Reactive behavior matters in PLC work for several reasons:

- Switching inductive loads produces voltage spikes that damage outputs and contacts unless suppressed.
- Capacitors and inductive coils draw large inrush currents that affect supply and protection sizing.
- Leakage through capacitance in cables and snubbers can falsely hold inputs on.
- Motors and transformers create lagging power factor, which affects wiring, transformer, and tariff considerations.
- Long cable runs and variable frequency drives (VFDs) introduce capacitive and inductive effects on signals.

**Key Points**

- **Inductance** ($L$, henries) opposes changes in **current**. An inductor resists a sudden current change by generating a voltage.
- **Capacitance** ($C$, farads) opposes changes in **voltage**. A capacitor resists a sudden voltage change by supplying or absorbing current.
- In AC circuits, inductors and capacitors present **reactance** ($X_L$, $X_C$) measured in ohms, and combine with resistance as **impedance** ($Z$).
- In an inductor, current **lags** voltage; in a capacitor, current **leads** voltage (up to 90° for ideal components).
- Reactive power ($Q$, VAR) is exchanged between source and component and does no net work, but it increases current and loading.
- Opening a circuit carrying inductive current produces a high-voltage spike requiring **flyback diodes**, **RC snubbers**, or **varistors**.
- Inductors and capacitors store energy and behave very differently at power-up (inrush), steady state, and shutdown.
- Component values, tolerances, inrush levels, and suppression effects vary by device and manufacturer. Always confirm against datasheets.

---

### Inductance

#### Magnetic Fields and Inductors

Current flowing through a conductor produces a magnetic field. Winding the conductor into a coil concentrates the field. When the current changes, the changing magnetic flux induces a voltage in the coil that opposes the change (Lenz's Law). This property is **inductance**.

The voltage across an ideal inductor is:

$$v_L(t) = L \frac{di}{dt}$$

Where $L$ is the inductance in henries (H), and $di/dt$ is the rate of change of current in amperes per second. One henry produces one volt when current changes at one ampere per second.

#### Inductance of a Coil

For a long solenoid (air or uniform core), an approximation is:

$$L = \frac{\mu N^2 A}{\ell}$$

Where $\mu$ is the permeability of the core material, $N$ is the number of turns, $A$ is the cross-sectional area, and $\ell$ is the coil length. Inductance rises with the square of the number of turns and with high-permeability iron cores. Actual device inductance depends on geometry and core saturation, so datasheet values or measurements are preferred.

#### Energy Stored in an Inductor

$$W_L = \frac{1}{2} L I^2$$

The energy resides in the magnetic field. This energy must go somewhere when the current path is interrupted, which is the origin of the inductive voltage spike.

#### Inductor Behavior in DC Circuits (RL Transient)

When a DC voltage $V$ is applied to a series resistor-inductor (RL) circuit, current rises exponentially:

$$i(t) = \frac{V}{R}\left(1 - e^{-t/\tau}\right)$$

The **time constant** is:

$$\tau = \frac{L}{R}$$

| Time | Current as Fraction of Final Value |
| --- | --- |
| $1\tau$ | 63.2% |
| $2\tau$ | 86.5% |
| $3\tau$ | 95.0% |
| $5\tau$ | 99.3% |

If the source is removed and the coil is shorted through a path of resistance, current decays as $i(t) = I_0 e^{-t/\tau}$.

**Example**

A 24 VDC solenoid coil has $R = 48\ \Omega$ and $L = 0.24\ \text{H}$. Find the time constant, final current, and the time to reach 95% of final current.

$$\tau = \frac{L}{R} = \frac{0.24}{48} = 0.005\ \text{s} = 5\ \text{ms}$$



$$I_{final} = \frac{24}{48} = 0.5\ \text{A}$$



$$t_{95\%} \approx 3\tau = 15\ \text{ms}$$

**Output**

| Quantity | Value |
| --- | --- |
| Time constant | 5 ms |
| Final current | 0.5 A |
| Time to 95% current | about 15 ms |

Real solenoid inductance varies with plunger position, so the actual current waveform shows a characteristic dip as the plunger moves. This example uses a fixed-inductance idealization.

#### Inductive Reactance

In an AC circuit, an inductor limits current by an amount that depends on frequency:

$$X_L = 2\pi f L$$

| Property | Behavior |
| --- | --- |
| At DC ($f = 0$) | $X_L = 0$; the inductor acts like a wire (its winding resistance remains) |
| At low frequency | Small reactance |
| At high frequency | Large reactance; the inductor chokes high-frequency current |
| Phase | Current lags voltage by up to 90° |

#### Inductor Applications in Automation

| Application | Function |
| --- | --- |
| Relay, contactor, and solenoid coils | Electromagnets that move armatures |
| Transformers | Couple AC energy between windings |
| Motor windings | Create rotating magnetic fields |
| Line reactors and chokes (VFD input and output) | Limit current rise, reduce harmonics, and protect drives |
| EMI filters | Block high-frequency noise |
| Inductive proximity sensors | Detect metal using an oscillating coil's changing inductance |
| LVDTs (linear variable differential transformers) | Measure position using coupled coils |

#### Series and Parallel Inductors (No Mutual Coupling)

$$L_{series} = L_1 + L_2 + \dots + L_n$$



$$\frac{1}{L_{parallel}} = \frac{1}{L_1} + \frac{1}{L_2} + \dots + \frac{1}{L_n}$$

These formulas assume the coils are magnetically independent. Coupled coils (such as transformer windings) require mutual inductance terms.

---

### Capacitance

#### Electric Fields and Capacitors

A capacitor consists of two conductive plates separated by an insulating dielectric. Applying a voltage causes charge to accumulate on the plates and store energy in the electric field.

$$Q = C \times V$$

Where $Q$ is stored charge in coulombs, $C$ is capacitance in farads (F), and $V$ is voltage. Practical capacitors are measured in microfarads ($\mu$F), nanofarads (nF), and picofarads (pF).

The current through an ideal capacitor is:

$$i_C(t) = C\frac{dv}{dt}$$

A capacitor passes current only while its voltage is changing. At steady DC, an ideal capacitor draws zero current (aside from leakage).

#### Capacitance of Parallel Plates

$$C = \frac{\varepsilon A}{d}$$

Where $\varepsilon$ is the permittivity of the dielectric, $A$ is the plate area, and $d$ is the plate separation. Cables also exhibit capacitance between conductors and between conductor and shield, scaling with length.

#### Energy Stored in a Capacitor

$$W_C = \frac{1}{2} C V^2$$

Charged capacitors in power supplies and drives can hold dangerous energy after power is removed.

#### Capacitor Behavior in DC Circuits (RC Transient)

For a series resistor-capacitor (RC) circuit charging from a DC source $V$:

$$v_C(t) = V\left(1 - e^{-t/\tau}\right) \qquad \tau = R \times C$$

The capacitor discharging through a resistor from an initial voltage $V_0$:

$$v_C(t) = V_0\, e^{-t/\tau}$$

| Time | Charging: Fraction of Final Voltage | Discharging: Fraction of Initial Voltage |
| --- | --- | --- |
| $1\tau$ | 63.2% | 36.8% |
| $2\tau$ | 86.5% | 13.5% |
| $3\tau$ | 95.0% | 5.0% |
| $5\tau$ | 99.3% | 0.7% |

**Example**

A 470 $\mu$F capacitor in a power supply is charged to 24 V and discharges through a 10 k$\Omega$ bleeder resistor. Find the time constant and the time for the voltage to fall below 1 V.

$$\tau = RC = 10{,}000 \times 470 \times 10^{-6} = 4.7\ \text{s}$$

Solving $1 = 24 e^{-t/\tau}$:

$$t = \tau \ln(24) = 4.7 \times 3.178 \approx 14.9\ \text{s}$$

**Output**

| Quantity | Value |
| --- | --- |
| Time constant | 4.7 s |
| Time to fall below 1 V | about 14.9 s |

#### Capacitive Reactance

$$X_C = \frac{1}{2\pi f C}$$

| Property | Behavior |
| --- | --- |
| At DC ($f = 0$) | $X_C \to \infty$; the capacitor blocks steady current |
| At low frequency | Large reactance |
| At high frequency | Small reactance; the capacitor passes high-frequency current |
| Phase | Current leads voltage by up to 90° |

#### Capacitor Applications in Automation

| Application | Function |
| --- | --- |
| Power supply smoothing (bulk capacitors) | Reduce ripple on rectified DC |
| Decoupling and bypass capacitors | Supply local transient current and suppress noise |
| Input filtering on PLC input modules | Debounce and reject noise (also sets input response time) |
| Motor-start and motor-run capacitors | Create phase shift for single-phase induction motors |
| Power factor correction banks | Supply leading reactive power to offset lagging loads |
| Snubber networks (RC) | Absorb switching transients across contacts or loads |
| Capacitive proximity sensors | Detect objects by changes in capacitance |
| Timing circuits | Use RC time constants for delays |
| VFD DC bus | Store energy between rectifier and inverter stages |

#### Series and Parallel Capacitors

$$C_{parallel} = C_1 + C_2 + \dots + C_n$$



$$\frac{1}{C_{series}} = \frac{1}{C_1} + \frac{1}{C_2} + \dots + \frac{1}{C_n}$$

These rules are the opposite of the resistor formulas. Series capacitors divide voltage inversely with their capacitance, and equalizing resistors are often added across series electrolytic capacitors to balance voltage. [Inference] Real capacitors with leakage differences can balance poorly without such resistors.

#### Capacitor Types (Practical Notes)

| Type | Typical Features | Use |
| --- | --- | --- |
| Aluminum electrolytic | High capacitance, polarized, limited life, sensitive to temperature | Bulk filtering in power supplies and drives |
| Film (polypropylene, polyester) | Stable, non-polarized, good for AC and snubbing | Motor run, snubbers, filters |
| Ceramic | Small, low inductance, wide range | Decoupling, high-frequency filtering |
| Tantalum | Compact, polarized, sensitive to surge | Compact electronics |
| Supercapacitor | Very high capacitance, low voltage per cell | Short-term backup |

Polarized capacitors installed backward can fail violently. Observe markings and voltage ratings.

---

### Comparison of Inductors and Capacitors

| Property | Inductor | Capacitor |
| --- | --- | --- |
| Stores energy in | Magnetic field | Electric field |
| Unit | Henry (H) | Farad (F) |
| Opposes change in | Current | Voltage |
| Governing equation | $v = L\,di/dt$ | $i = C\,dv/dt$ |
| Energy | $\tfrac{1}{2}LI^2$ | $\tfrac{1}{2}CV^2$ |
| Reactance | $X_L = 2\pi f L$ | $X_C = 1/(2\pi f C)$ |
| Behavior at DC steady state | Short circuit | Open circuit |
| Behavior at high frequency | High impedance | Low impedance |
| Phase of current vs voltage | Lags by up to 90° | Leads by up to 90° |
| Time constant (with resistor) | $\tau = L/R$ | $\tau = RC$ |
| Sudden-change behavior | Current cannot change instantly | Voltage cannot change instantly |
| Danger when interrupted or shorted | Voltage spike when current path opens | Large current surge when charging an empty capacitor |
| Reactive power | Absorbs lagging VARs | Supplies leading VARs |

#### Reactance vs Frequency Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 320" width="560" height="320" role="img" aria-label="Schematic plot of inductive and capacitive reactance versus frequency">
<title>Reactance versus Frequency (svg_diagram)</title>
<rect x="0" y="0" width="560" height="320" fill="#ffffff" />
<text x="280" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Reactance versus Frequency (svg_diagram)</text>
<line x1="70" y1="270" x2="520" y2="270" stroke="#222222" stroke-width="1.5" />
<line x1="70" y1="270" x2="70" y2="45" stroke="#222222" stroke-width="1.5" />
<text x="525" y="274" font-family="Arial, sans-serif" font-size="12" fill="#222222">f</text>
<text x="62" y="52" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">X (Ω)</text>
<line x1="70" y1="268" x2="480" y2="60" stroke="#1f4e9c" stroke-width="3" />
<path d="M85,55 C100,150 130,215 200,240 C280,258 380,264 480,267" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="400" y="85" font-family="Arial, sans-serif" font-size="13" fill="#1f4e9c">X_L = 2πfL (rises linearly)</text>
<text x="250" y="225" font-family="Arial, sans-serif" font-size="13" fill="#c0392b">X_C = 1/(2πfC) (falls)</text>
<text x="280" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Schematic only, not to scale; curves cross at the resonant frequency of a series or parallel LC pair</text>
</svg>

---

### AC Circuits with Reactance

#### Phase Relationships

| Element | Current relative to voltage | Phase angle |
| --- | --- | --- |
| Resistor | In phase | 0° |
| Ideal inductor | Lags | −90° |
| Ideal capacitor | Leads | +90° |

A common memory aid is **ELI the ICE man**: in an inductor (L), voltage (E) leads current (I); in a capacitor (C), current (I) leads voltage (E).

#### Impedance

Impedance $Z$ is the total opposition to AC current. In a series R-L-C circuit:

$$Z = \sqrt{R^2 + (X_L - X_C)^2}$$



$$\phi = \arctan\left(\frac{X_L - X_C}{R}\right)$$



$$I_{RMS} = \frac{V_{RMS}}{Z}$$

A positive $\phi$ indicates an inductive (lagging) circuit, and a negative $\phi$ indicates a capacitive (leading) circuit.

For a series R-L circuit:

$$Z = \sqrt{R^2 + X_L^2} \qquad \phi = \arctan\left(\frac{X_L}{R}\right)$$

#### Phasor Relationships

```mermaid
flowchart TD
    A["Series R-L-C circuit"] --> B["Resistance R: voltage in phase with current"]
    A --> C["Inductive reactance X_L: voltage leads current by 90 degrees"]
    A --> D["Capacitive reactance X_C: voltage lags current by 90 degrees"]
    C --> E["Net reactance X = X_L - X_C"]
    D --> E
    B --> F["Impedance Z = sqrt(R^2 + X^2)"]
    E --> F
    F --> G["Phase angle phi = arctan(X / R)"]
    G --> H{"Sign of X"}
    H -- "X greater than 0" --> I["Inductive: current lags voltage"]
    H -- "X less than 0" --> J["Capacitive: current leads voltage"]
    H -- "X equals 0" --> K["Resonance: purely resistive"]
```

**Example**

A solenoid coil is modeled as $R = 40\ \Omega$ in series with $L = 0.3\ \text{H}$, supplied by 230 VAC at 50 Hz. Find reactance, impedance, current, phase angle, and power factor.

$$X_L = 2\pi \times 50 \times 0.3 \approx 94.25\ \Omega$$



$$Z = \sqrt{40^2 + 94.25^2} = \sqrt{1600 + 8883} \approx 102.4\ \Omega$$



$$I = \frac{230}{102.4} \approx 2.246\ \text{A}$$



$$\phi = \arctan\left(\frac{94.25}{40}\right) \approx 67.0^\circ$$



$$PF = \cos\phi = \frac{R}{Z} = \frac{40}{102.4} \approx 0.391$$

**Output**

| Quantity | Value |
| --- | --- |
| Inductive reactance | about 94.25 Ω |
| Impedance | about 102.4 Ω |
| Current | about 2.25 A |
| Phase angle | about 67.0° lagging |
| Power factor | about 0.39 |

If this same coil were connected to 230 VDC (which it should not be unless rated for it), the steady current would be limited only by the 40 Ω resistance, giving 5.75 A, more than twice the AC value. AC coils overheat on DC for this reason.

#### Resonance

In a series R-L-C circuit, resonance occurs when $X_L = X_C$:

$$f_0 = \frac{1}{2\pi\sqrt{LC}}$$

At resonance in a series circuit, the reactances cancel, impedance is minimum ($Z = R$), and current is maximum. In a parallel L-C circuit, impedance becomes very high and the line current is minimum. Voltages across the individual L and C in a series resonant circuit can be many times the source voltage.

**Example**

A line reactor with $L = 2\ \text{mH}$ and a power-factor-correction capacitor with $C = 100\ \mu\text{F}$ form a resonant pair. Find the resonant frequency.

$$f_0 = \frac{1}{2\pi\sqrt{0.002 \times 100 \times 10^{-6}}} = \frac{1}{2\pi \times 4.472 \times 10^{-4}} \approx 356\ \text{Hz}$$

**Output**

The resonant frequency is about 356 Hz. Because this lies near the 7th harmonic of a 50 Hz system (350 Hz), a nonlinear load such as a VFD could excite this resonance. This is why capacitor banks in harmonic-rich plants are often detuned with series reactors. [Inference] Whether a resonance problem would actually occur depends on the real network impedance and harmonic spectrum.

---

### Reactive Loads and AC Power

#### Real, Reactive, and Apparent Power

| Quantity | Symbol | Unit | Meaning |
| --- | --- | --- | --- |
| Real (active) power | $P$ | W | Power converted to work or heat |
| Reactive power | $Q$ | VAR | Power oscillating between source and the load's magnetic or electric field |
| Apparent power | $S$ | VA | $V_{RMS} \times I_{RMS}$ |

$$P = V I\cos\phi \qquad Q = V I\sin\phi \qquad S = VI \qquad S^2 = P^2 + Q^2$$

By convention, inductive loads absorb positive reactive power (lagging) and capacitive loads supply reactive power (leading). Reactive power flows back and forth through the wiring each cycle, so the conductors, breakers, and transformers carry its current even though it does no net work.

#### Power Triangle

```mermaid
flowchart LR
    S["Apparent power S (VA)"] --> P["Real power P (W) = S cos(phi)"]
    S --> Q["Reactive power Q (VAR) = S sin(phi)"]
    P --> PF["Power factor = P / S"]
    Q --> L["Inductive load: Q positive, lagging"]
    Q --> C["Capacitive load: Q negative, leading"]
```

#### Power Factor of Common Loads

| Load | Typical Power Factor (varies widely) | Type |
| --- | --- | --- |
| Resistive heater, incandescent lamp | About 1.0 | Resistive |
| Induction motor at full load | About 0.8 to 0.9 | Inductive |
| Induction motor lightly loaded | About 0.2 to 0.5 | Inductive |
| Transformer with no load | Low, often below 0.5 | Inductive |
| Contactor or solenoid AC coil | About 0.3 to 0.5 (varies by design) | Inductive |
| Switched-mode power supply without PFC | About 0.5 to 0.7 | Nonlinear (distorted) |
| Switched-mode power supply with active PFC | Above 0.9 | Near-resistive |
| Capacitor bank | Near zero, leading | Capacitive |

Values depend on design, loading, and manufacturer and are shown only as indicative ranges.

**Note on nonlinear loads:** For loads with distorted current, the simple relation $PF = \cos\phi$ does not hold. In these cases the true power factor is the product of the displacement power factor and a distortion factor, and a True RMS meter or power quality analyzer is needed.

#### Why Reactive Current Matters

At constant real power and voltage, the current increases as power factor falls:

$$I = \frac{P}{V \times PF}$$

**Example**

A 5 kW single-phase load on 230 VAC draws how much current at $PF = 1.0$ and at $PF = 0.7$?

$$I_{1.0} = \frac{5000}{230 \times 1.0} \approx 21.7\ \text{A}$$



$$I_{0.7} = \frac{5000}{230 \times 0.7} \approx 31.1\ \text{A}$$

**Output**

| Power Factor | Line Current |
| --- | --- |
| 1.0 | about 21.7 A |
| 0.7 | about 31.1 A |

The lower power factor requires about 43% more current for the same useful power, increasing $I^2 R$ losses in wiring by roughly a factor of two ($1/0.7^2 \approx 2.04$).

#### Power Factor Correction

Capacitors placed near an inductive load supply the reactive power locally. The required capacitor reactive power to improve power factor from $PF_1$ to $PF_2$ at constant real power is:

$$Q_C = P\left(\tan\phi_1 - \tan\phi_2\right)$$

For a single-phase capacitor, the capacitance needed is:

$$C = \frac{Q_C}{2\pi f V^2}$$

**Example**

A single-phase 230 V, 50 Hz load of 4 kW has a power factor of 0.75 lagging. Find the capacitor needed to correct to 0.95.

$$\phi_1 = \arccos(0.75) = 41.41^\circ \quad \tan\phi_1 = 0.882$$



$$\phi_2 = \arccos(0.95) = 18.19^\circ \quad \tan\phi_2 = 0.329$$



$$Q_C = 4000 \times (0.882 - 0.329) \approx 2212\ \text{VAR}$$



$$C = \frac{2212}{2\pi \times 50 \times 230^2} = \frac{2212}{16{,}619{,}000} \approx 1.33 \times 10^{-4}\ \text{F} \approx 133\ \mu\text{F}$$

**Output**

| Quantity | Value |
| --- | --- |
| Required reactive power | about 2.21 kVAR |
| Capacitance | about 133 $\mu$F |

For fluctuating loads, fixed capacitors can overcorrect and lead to a leading power factor. Automatic power factor controllers switch capacitor stages as load changes. Correction adjacent to motors requires care when using soft starters or VFDs, and manufacturer guidance applies.

---

### Switching Inductive Loads

#### The Inductive Kick

When current through an inductor is suddenly interrupted, the magnetic field collapses and the inductor generates a voltage in an attempt to maintain the current:

$$v_L = -L\frac{di}{dt}$$

With a fast switch opening, $di/dt$ becomes very large, and the voltage can reach hundreds or thousands of volts until an arc or breakdown provides a path. This voltage spike can destroy transistor outputs, damage relay contacts through arcing, and inject noise into nearby circuits.

**Example**

A solenoid with $L = 0.5\ \text{H}$ carries 0.5 A, and the current is interrupted in 10 $\mu$s. Estimate the induced voltage magnitude.

$$|v_L| \approx L \frac{\Delta i}{\Delta t} = 0.5 \times \frac{0.5}{10 \times 10^{-6}} = 25{,}000\ \text{V}$$

**Output**

The idealized estimate is 25 kV. In practice the voltage is limited by stray capacitance, arcing across the switching contact, or breakdown of the switching device. The value shows why unsuppressed inductive loads are hazardous to electronic outputs and contacts, though real peak values vary.

#### Suppression Methods

| Load Type | Method | How It Works | Trade-offs |
| --- | --- | --- | --- |
| DC coil | Flyback (freewheeling) diode across the coil, cathode to positive | Provides a path for coil current to circulate and decay | Slows release time of relays and solenoid valves; polarity must be correct |
| DC coil | Diode plus Zener in series (reverse) across the coil | Allows current to decay faster while clamping voltage at the Zener level | Faster release; added component and Zener power rating to consider |
| DC coil | Varistor (MOV) or TVS diode across coil | Clamps voltage at a defined level | Moderate release delay; clamp voltage must be below the output rating |
| DC coil | RC network across the coil | Absorbs transient energy | Larger release delay than clamping methods in some designs |
| AC coil | RC snubber across the coil or contact | Absorbs spike energy and limits $dv/dt$ | Leakage current through the snubber capacitor at AC; can hold small loads or inputs on |
| AC coil | Varistor (MOV) across coil | Clamps spike voltage | Clamp rating must exceed peak supply voltage; varistors degrade with repeated surges |
| Relay contact | RC snubber across the contact | Reduces arcing | Leakage through the snubber when open |

#### Flyback Diode Circuit Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 300" width="560" height="300" role="img" aria-label="DC coil driven by a transistor output with a flyback diode">
<title>Flyback Diode Across a DC Coil (svg_diagram)</title>
<rect x="0" y="0" width="560" height="300" fill="#ffffff" />
<text x="280" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Flyback Diode Across a DC Coil (svg_diagram)</text>
<line x1="80" y1="60" x2="460" y2="60" stroke="#222222" stroke-width="2.5" />
<text x="60" y="64" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#222222">+24 V</text>
<line x1="280" y1="60" x2="280" y2="100" stroke="#222222" stroke-width="2.5" />
<polyline points="280,100 292,110 268,125 292,140 268,155 292,170 280,180" fill="none" stroke="#222222" stroke-width="2.5" />
<text x="305" y="143" font-family="Arial, sans-serif" font-size="14" fill="#1f4e9c">Coil (L, R)</text>
<line x1="280" y1="180" x2="280" y2="215" stroke="#222222" stroke-width="2.5" />
<rect x="255" y="215" width="50" height="28" fill="#f2f2f2" stroke="#222222" stroke-width="2" />
<text x="280" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">PLC out</text>
<line x1="280" y1="243" x2="280" y2="265" stroke="#222222" stroke-width="2.5" />
<line x1="80" y1="265" x2="460" y2="265" stroke="#222222" stroke-width="2.5" />
<text x="60" y="269" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#222222">0 V</text>
<line x1="400" y1="60" x2="400" y2="115" stroke="#222222" stroke-width="2.5" />
<polygon points="385,115 415,115 400,145" fill="#c0392b" stroke="#222222" stroke-width="2" />
<line x1="385" y1="145" x2="415" y2="145" stroke="#222222" stroke-width="3" />
<line x1="400" y1="145" x2="400" y2="180" stroke="#222222" stroke-width="2.5" />
<line x1="400" y1="180" x2="280" y2="180" stroke="#222222" stroke-width="2.5" />
<text x="425" y="135" font-family="Arial, sans-serif" font-size="13" fill="#c0392b">Flyback diode</text>
<text x="425" y="152" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">(cathode to +24 V)</text>
<circle cx="400" cy="60" r="4" fill="#222222" />
<circle cx="280" cy="180" r="4" fill="#222222" />
</svg>

The diode is reverse biased during normal operation. When the output turns off, the coil voltage reverses, the diode conducts, and the coil current decays through the diode and the coil's own resistance instead of through the switch.

#### Release Time Effect

With a flyback diode, the decay time constant is approximately:

$$\tau_{decay} \approx \frac{L}{R_{coil} + R_{diode}}$$

The small series resistance of the diode path gives a long time constant, which delays armature release. A series Zener raises the effective decay voltage and speeds release. Specific component values should follow the coil and output module datasheets.

#### AC Output and Leakage Considerations

An RC snubber across an AC output (a triac output module often includes one internally) passes a small leakage current when the output is off:

$$I_{leak} \approx \frac{V}{X_C} = V \times 2\pi f C$$

**Example**

A snubber capacitor of 0.1 $\mu$F is across a triac output on 230 VAC at 50 Hz. Find the leakage current through the capacitor.

$$X_C = \frac{1}{2\pi \times 50 \times 0.1 \times 10^{-6}} \approx 31{,}831\ \Omega$$



$$I_{leak} \approx \frac{230}{31{,}831} \approx 7.2\ \text{mA}$$

**Output**

About 7.2 mA flows through the snubber while the output is off. A small relay, indicator lamp, or high-impedance PLC input connected to this output may stay partly energized. A bleeder resistor in parallel with the load, sized following the manufacturer's recommendation, diverts the leakage current.

#### Contact Arcing and Contact Ratings

Contact ratings differ for resistive and inductive loads, and for AC versus DC. DC inductive loads are most severe on contacts because the current has no zero crossing to help extinguish the arc. Contact datasheets provide separate ratings (often labeled AC-15 or DC-13 for electromagnetic loads under IEC utilization categories). Use the rating that matches the load type. Relay life depends strongly on suppression and load type.

---

### Inrush and Transient Behavior

#### Inductive Inrush

| Device | Inrush Behavior |
| --- | --- |
| AC contactor or solenoid coil | With the armature open, inductance is low and current is several times the sealed (holding) current; as the armature closes, inductance rises and current falls |
| Transformer | Magnetizing inrush on energization can reach many times rated current for a few cycles, depending on residual flux and switching angle |
| AC induction motor | Starting current commonly several times full-load current until the rotor accelerates |
| DC solenoid | Current rises with $\tau = L/R$; no mechanical inrush effect as large as AC coils because DC coil current depends on resistance |

If an AC coil armature is blocked open, the coil remains at inrush current level and can burn out. Verify that the armature seats and the supply voltage is within the coil's tolerance.

#### Capacitive Inrush

A discharged capacitor behaves as a short circuit at the instant a voltage is applied. The initial current limited only by supply and wiring resistance can be very high:

$$I_{peak} \approx \frac{V}{R_{series}}$$

Switched-mode power supplies include inrush limiting (such as NTC thermistors or active circuits), and datasheets list the inrush current and the allowable repetition. Multiple supplies switched simultaneously add inrush, which can trip breakers. Supply output capacitance also affects loads with large input capacitors.

**Example**

A 24 VDC load with an input capacitor is connected hot to a supply that can supply very high current. The loop resistance (wiring plus capacitor ESR) is 0.1 $\Omega$. Estimate the peak inrush current.

$$I_{peak} \approx \frac{24}{0.1} = 240\ \text{A}$$

**Output**

The idealized peak is 240 A, though it lasts for only a short time determined by $\tau = R C$, and the supply's current limit, wire inductance, and connector contact resistance reduce the real value. The estimate demonstrates why hot-plugging large capacitive loads can damage connectors or trip supply protection, and why inrush limiting and soft-start circuits are used.

#### Overvoltage From Switching Reactive Circuits

Switching a cable with capacitance and inductance can create ringing transients. Long cables to VFD-driven motors can see voltage reflections at the motor terminals higher than the DC bus level. Output reactors or dv/dt filters limit this stress. The effect depends on cable length, drive switching edge speed, and motor insulation rating, and varies by installation. [Inference] Manufacturers publish maximum cable lengths and recommended filters.

---

### Reactive Elements in PLC Hardware and Signals

#### PLC Input Filtering

Digital input modules typically include an RC filter that delays response to reject noise and contact bounce.

| Filter Setting | Effect |
| --- | --- |
| Longer filter time | Better noise rejection; slower detection of short pulses |
| Shorter filter time | Faster response; more susceptible to noise |

High-speed counter inputs generally use dedicated, faster filtering. The filter time constant is set by the module's internal resistance and capacitance and is often configurable. Confirm values and options in the module documentation.

#### Cable Capacitance and Inductance

| Effect | Consequence |
| --- | --- |
| Conductor-to-conductor capacitance | Couples AC noise; distorts fast edges; leakage can hold sensitive inputs on |
| Conductor-to-shield capacitance | Provides noise path to shield or ground; loads high-frequency signals |
| Loop inductance | Limits fast current changes; creates ringing when switching quickly |
| Long parallel runs of power and signal cables | Increase capacitive and inductive coupling |

Capacitive coupling from a long parallel AC cable can produce a measurable voltage on a floating or high-impedance PLC input, causing false ON readings. Mitigation includes separating cables, using shielded twisted pairs, and adding a load resistor across the input where the manufacturer allows it.

#### Analog Signals and Filters

Analog input modules often include low-pass filters that use RC networks:

$$f_c = \frac{1}{2\pi R C}$$

$f_c$ is the cutoff frequency at which the output amplitude falls to about 70.7% of the input (a $-3$ dB point).

**Example**

A simple RC low-pass filter uses $R = 10\ \text{k}\Omega$ and $C = 1\ \mu\text{F}$. Find the cutoff frequency.

$$f_c = \frac{1}{2\pi \times 10{,}000 \times 1 \times 10^{-6}} \approx 15.9\ \text{Hz}$$

**Output**

Signals well below 15.9 Hz pass with little attenuation, and noise at frequencies well above it is reduced. Heavy filtering slows the response of the measured value, so selection involves a trade-off between noise and response time.

#### Two-Wire Sensor Leakage

Many two-wire AC and DC sensors draw a small off-state current for their own operation. Together with capacitive snubbers, this leakage can keep an input partially energized. Check the sensor leakage specification against the input module's maximum off-state current.

#### Inductive Proximity Sensors

An inductive sensor contains an oscillator with a coil. A metal target in the coil's field changes the oscillator amplitude, and the electronics convert that change into a switching output. Sensing range depends on target material and size, and the sensor datasheet provides correction factors.

#### PLC Program Considerations

Reactive behavior shows up in the program indirectly. Output devices such as solenoids and contactors respond with delays due to coil inductance and mechanical motion, and these delays should be considered in sequencing and timer values.

**Example**

Structured Text for a solenoid-driven clamp, with a settling delay and a confirmation timeout, in place of assuming an instantaneous response:

```iecst
PROGRAM PRG_ClampControl
VAR
    ClampCmd      : BOOL;    // command to solenoid output
    ClampClosedLS : BOOL;    // limit switch input: clamp closed
    tOnDelay      : TON;     // allow for coil and mechanical response
    tConfirm      : TON;     // confirmation timeout
    ClampFault    : BOOL;
END_VAR

// Allow time for coil energization and armature travel before reading the limit switch
tOnDelay(IN := ClampCmd, PT := T#150ms);

// Confirmation timeout: clamp should be closed within 1 s of the command
tConfirm(IN := ClampCmd AND NOT ClampClosedLS, PT := T#1s);

ClampFault := tConfirm.Q;

// Remove the command on fault
IF ClampFault THEN
    ClampCmd := FALSE;
END_IF;
END_PROGRAM
```

The delay and timeout values are placeholders. Actual times depend on the valve, supply pressure, coil suppression method (which affects release time), and mechanical load, so they should be set from measurements or manufacturer data.

---

### Measurement and Testing

| Measurement | Method | Notes |
| --- | --- | --- |
| Inductance | LCR meter | Measurement frequency affects the reading; coils with iron cores change with current and plunger position |
| Capacitance | LCR meter or multimeter with capacitance function | Discharge the capacitor and remove it from the circuit first |
| Coil DC resistance | Multimeter in resistance mode with power off | Detects open or shorted windings; compare with the datasheet |
| Reactive power and power factor | Power analyzer or power quality meter | Use True RMS, three-phase capable meters for motors and drives |
| Inrush current | Clamp meter with inrush function or oscilloscope with a current probe | Capture the first few cycles after energization |
| Switching transients | Oscilloscope with a suitable high-voltage probe | Observe spikes across the load or the output terminal |
| Ripple on a DC supply | Oscilloscope with AC coupling | Verify bulk capacitor condition |
| Capacitor health | ESR meter or in-circuit capacitance test | Aged electrolytics lose capacitance and gain ESR |

#### Safety When Working With Reactive Components

- **Discharge capacitors** before handling, especially in power supplies, VFDs, and power factor correction banks, following the manufacturer's discharge time and verifying with a meter.
- **Inductors can carry current and stored energy.** Opening a live inductive circuit can produce dangerous voltages and arcing.
- Use properly rated instruments (CAT rating, voltage rating of the probe) for transient and high-voltage measurements.
- Follow lockout/tagout (LOTO) procedures, and work only if qualified under local regulations.
- Do not measure resistance or capacitance in circuits that are energized or contain charged capacitors.

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| PLC transistor output fails repeatedly | Missing or reversed flyback diode on an inductive load, overcurrent | Inspect the suppression device and polarity; check load current |
| Relay output contacts weld or pit | Inductive or capacitive inrush with no contact protection | Verify contact rating for load type; add snubber or arc suppression |
| AC load stays faintly energized when the output is off | Snubber or output leakage current | Measure voltage across the load; add a bleeder resistor if the manufacturer recommends it |
| Input shows ON with sensor disconnected | Capacitive coupling from parallel AC cabling or leakage | Separate cables; use shielded cable; verify input off-state current rating |
| Solenoid valve releases slowly | Flyback diode slows decay | Consider Zener-diode or varistor suppression within device guidance |
| Contactor chatters or hums | Low coil voltage, dirty pole face (AC), broken shading ring | Measure coil voltage at pull-in; inspect and clean the contacts and armature |
| AC coil overheats | Armature not seating, over-voltage, or wrong frequency | Measure coil current; confirm voltage and frequency match the coil rating |
| Breaker trips when switching on power supplies or transformers | Inrush current | Review inrush data; stagger startup or select a breaker with a suitable trip curve |
| Power supply has high ripple or resets under load | Aged filter capacitors | Measure ripple with a scope; replace the supply or capacitors |
| Low power factor charged by utility | Lightly loaded motors, transformers | Measure PF; consider correction or right-sizing motors |
| Capacitor bank fuses blow or capacitors bulge | Harmonic resonance, overvoltage, ageing | Perform a harmonic study; consider detuned reactors |
| VFD motor shows insulation failures | Voltage reflection on a long cable | Use output reactors, dv/dt filters, or shorter cable, per the drive manual |

#### Diagnostic Flow for an Inductive Output Failure

```mermaid
flowchart TD
    A["PLC output module failed or output damaged"] --> B{"Is the load inductive: coil, solenoid, or contactor?"}
    B -- "No" --> C["Check for overload, short circuit, or wiring fault"]
    B -- "Yes" --> D{"Suppression device fitted across the load?"}
    D -- "No" --> E["Fit a flyback diode for DC, or an RC snubber or varistor for AC"]
    D -- "Yes" --> F{"Polarity and rating correct?"}
    F -- "No" --> G["Correct the diode polarity; use a rating above the supply voltage and load current"]
    F -- "Yes" --> H{"Suppression close to the load terminals?"}
    H -- "No" --> I["Relocate the suppression next to the coil to limit loop inductance and radiated noise"]
    H -- "Yes" --> J["Check output current, ambient temperature, and switching frequency against the datasheet"]
```

---

### Design Considerations

1. **Always suppress inductive loads** switched by PLC outputs, relays, and contacts. Use a method matched to AC or DC and to the release-time requirement.
2. **Mount suppression devices at the load**, directly across the coil terminals, to keep the transient loop small. Many coils and relay bases offer plug-in suppression modules.
3. **Use ratings for the correct load category.** Select relay and contactor contacts and output modules for the inductive duty (AC-15 or DC-13 type ratings, or manufacturer equivalents), not only resistive current.
4. **Allow for inrush current** from coils, transformers, motors, and capacitive loads when sizing supplies, fuses, and breakers.
5. **Consider release time** when selecting suppression for valves or brakes where fast drop-out matters.
6. **Check leakage** from snubbers, sensors, and cables against the input module's off-state current limit.
7. **Separate and shield** low-level signals from power cables to limit capacitive and inductive coupling.
8. **Be careful with power factor correction** on systems with harmonics or VFDs. Use detuned reactors where recommended, and consult standards and manufacturer instructions.
9. **Respect capacitor ratings:** voltage, ripple current, temperature, and polarity. Derate for temperature and expected life.
10. **Do not substitute coils** with different voltage type or frequency. An AC coil on DC, or a 60 Hz coil on a 50 Hz supply, can overheat or fail to operate properly.

---

### Common Mistakes

1. **Omitting flyback or snubber protection** on inductive loads.
2. **Reversing the polarity of a flyback diode,** which creates a short circuit across the supply when the output turns on.
3. **Using AC suppression on a DC load or DC suppression on an AC load.** A diode across an AC coil conducts every half-cycle and creates a short circuit.
4. **Connecting an AC coil to DC** and expecting it to operate correctly. DC current is limited only by winding resistance and typically overheats the coil.
5. **Treating inductive loads as resistive** when sizing relays and contacts.
6. **Ignoring leakage current** from snubbers and sensors that keeps inputs or low-power loads energized.
7. **Neglecting inrush** when sizing breakers, fuses, and power supplies.
8. **Confusing reactive power (VAR) with real power (W)** when interpreting meter readings and sizing equipment.
9. **Installing power factor correction capacitors** without considering harmonics and resonance.
10. **Measuring capacitor or coil values in-circuit** where parallel paths distort the reading.
11. **Handling charged capacitors** without verifying that they are discharged.
12. **Using non-True RMS meters** on distorted waveforms from drives and switched-mode supplies.
13. **Assuming instantaneous actuator response** in PLC logic and ignoring coil inductance and mechanical delay.

---

### Quick Reference Summary

| Item | Formula or Fact |
| --- | --- |
| Inductor voltage | $v = L\,di/dt$ |
| Capacitor current | $i = C\,dv/dt$ |
| Inductor energy | $W = \tfrac{1}{2}LI^2$ |
| Capacitor energy | $W = \tfrac{1}{2}CV^2$ |
| Inductive reactance | $X_L = 2\pi f L$ |
| Capacitive reactance | $X_C = 1/(2\pi f C)$ |
| RL time constant | $\tau = L/R$ |
| RC time constant | $\tau = RC$ |
| Impedance (series RLC) | $Z = \sqrt{R^2 + (X_L - X_C)^2}$ |
| Phase angle | $\phi = \arctan\big((X_L - X_C)/R\big)$ |
| Resonant frequency | $f_0 = 1/(2\pi\sqrt{LC})$ |
| Real power | $P = VI\cos\phi$ |
| Reactive power | $Q = VI\sin\phi$ |
| Apparent power | $S = VI$ |
| Power factor | $PF = P/S$ (sinusoidal) |
| Correction capacitor VAR | $Q_C = P(\tan\phi_1 - \tan\phi_2)$ |
| RC low-pass cutoff | $f_c = 1/(2\pi RC)$ |
| Series inductors | $L = L_1 + L_2 + \dots$ (uncoupled) |
| Parallel capacitors | $C = C_1 + C_2 + \dots$ |
| Inductor at DC steady state | Acts as a short circuit (winding resistance remains) |
| Capacitor at DC steady state | Acts as an open circuit |
| Phase memory aid | ELI the ICE man |

**Conclusion**

Inductance and capacitance introduce time-dependent and frequency-dependent behavior that resistance alone cannot describe. Inductors store energy in magnetic fields, resist current change, lag voltage, and generate dangerous voltage spikes when interrupted. Capacitors store energy in electric fields, resist voltage change, lead voltage in phase, and draw large currents when charging. In AC systems these effects produce reactance, impedance, phase shift, and reactive power, which lower power factor and raise current in conductors and transformers. In PLC panels, the practical consequences include suppression of inductive loads at every PLC output and coil, correct contact and output ratings for inductive duty, allowance for inrush current, control of leakage that can falsely hold inputs on, careful application of power factor correction, and appropriate filtering of inputs and analog signals. Component behavior, ratings, and suppression effects vary by device and manufacturer, so confirm all values against datasheets and local codes.

**Related Topics**

- Impedance, Phasors, and Complex Power Analysis
- Transformers and Magnetic Circuits
- Relay, Contactor, and Solenoid Coil Selection
- Surge Suppression: Flyback Diodes, Snubbers, Varistors, and TVS Devices
- Power Factor Correction and Harmonic Filtering
- Line Reactors, dv/dt Filters, and VFD Output Filtering
- Switched-Mode Power Supply Inrush and Hold-Up Characteristics
- Electromagnetic Compatibility, Shielding, and Grounding
- Input Filtering and Debounce on PLC Digital Inputs
- Analog Signal Conditioning and Filtering
- Contact Ratings and Utilization Categories (AC-15, DC-13)
- Lockout/Tagout and Capacitor Discharge Safety