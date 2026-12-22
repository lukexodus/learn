## Driving Inductive and Capacitive Loads

### Overview

A digital output module switches loads that are not purely resistive. **Inductive loads** (solenoid valves, relay and contactor coils, brakes, small motors, transformers) store energy in a magnetic field. They resist sudden changes in current and generate a high-voltage spike when switched off. **Capacitive loads** (LED drivers, switching power supplies, DC-DC converters, electronic ballasts, long cable runs, filter capacitors) resist sudden changes in voltage. They draw a very large, brief charging current when switched on.

These loads stress output hardware differently from heaters and indicator lamps. The spike or surge can exceed the output's voltage or surge-current capability even when the steady-state current is well within the nominal rating. This topic covers the physics of these loads, how each output technology (relay, triac, transistor) responds, how to size and place suppression and inrush-limiting components, and how to verify and troubleshoot the result.

Output ratings, internal clamp characteristics, surge limits, and short-circuit behavior vary by manufacturer, series, and hardware revision. All numeric values below are illustrative and must be verified against the datasheet of the specific module and the load.

**Key Points**

- Inductive loads cause turn-off voltage spikes; capacitive loads cause turn-on current surges.
- Many transistor outputs include a limited internal clamp, but it is rated for a specified maximum inductance, current, and switching frequency. Large or fast-cycled coils usually need external suppression.
- DC coils are suppressed with a flyback diode, diode plus Zener or TVS, or diode plus resistor. AC coils are suppressed with an RC snubber, a varistor (MOV), or a TVS device.
- Adding a plain flyback diode lengthens drop-out time; a Zener or resistor in series with the diode shortens it at the price of a higher voltage spike.
- Suppression belongs at the load terminals, with short leads, and must be oriented correctly for the output type.
- Capacitive inrush can trip current limiting or short-circuit detection, overheat transistors, and weld relay contacts. Use inrush limiting, soft-start, or an interposing relay.
- When a load exceeds the module's capability, drive an interposing relay or contactor coil instead and let the contacts switch the heavy load.

---

### Why Reactive Loads Differ From Resistive Loads

| Property | Resistive | Inductive | Capacitive |
| --- | --- | --- | --- |
| Governing relationship | $v = iR$ | $v = L\frac{di}{dt}$ | $i = C\frac{dv}{dt}$ |
| What cannot change instantly | Nothing | Current | Voltage |
| Turn-on stress | Minimal (heater elements: mild) | Gradual current rise (DC); inrush for AC coils | Very high current surge |
| Turn-off stress | Minimal | Voltage spike (kickback) | Minimal |
| Typical output failure mode | Overload only | Overvoltage, contact arcing, welded contacts | Overcurrent, current-limit trip, contact welding |

---

### Inductive Loads

#### Common Examples

| Load | Notes |
| --- | --- |
| DC solenoid valve | Inductance depends on armature position and is higher when sealed |
| DC relay coil | Small energy, but fast cycling is common |
| AC/DC contactor coil | AC coils have an inrush (pull-in) current several times the holding current |
| Brake and clutch coils | Often higher energy and higher current |
| Small AC or DC motor | Large inrush; usually driven through a contactor |
| Transformer primary | Magnetizing inrush on energization |
| Proportional valve coil | May be PWM-driven; has its own frequency requirements |

#### Turn-Off Physics

The energy stored in an inductor carrying current $I_0$ is:

$$E = \frac{1}{2}LI_0^2$$

When the switch opens, the current path is interrupted and the inductor tries to keep the current flowing. The voltage rises until something conducts: an internal clamp, an avalanche breakdown of the output transistor, an arc across relay contacts, or an external suppressor.

For a DC coil, the electrical time constant is:

$$\tau = \frac{L}{R}$$

With a suppression path that offers a resistance $R_s$ in the freewheeling loop (in addition to the coil resistance $R$), current decays as:

$$i(t) = I_0\,e^{-t/\tau_s}, \qquad \tau_s = \frac{L}{R + R_s}$$

#### Turn-On Behavior

For a DC coil, current rises exponentially:

$$i(t) = \frac{V}{R}\left(1 - e^{-t/\tau}\right)$$

A pulse that is short relative to $\tau$ may not allow the coil to reach pull-in current. A solenoid's inductance rises as its armature closes, so published $L$ values are usually sealed-state figures and the real behavior is not a single clean exponential.

AC coils behave differently: the impedance of an open magnetic circuit is lower than that of a sealed one, so the inrush (pull-in) current at energization is several times the holding current, and a surge rating on the output must cover it.

#### Illustrative Inrush Multipliers

| Load | Typical Peak vs. Steady State | Duration |
| --- | --- | --- |
| Incandescent lamp | roughly 10–15× | tens to hundreds of milliseconds |
| AC contactor coil (pull-in) | roughly 5–10× holding | one to several cycles |
| Induction motor, direct on line | roughly 5–8× full-load current | up to seconds |
| Transformer magnetizing inrush | roughly 5–15× | several cycles |
| LED driver or SMPS with bulk capacitor | can be tens of times rated current | microseconds to milliseconds |

[Inference] These ranges are generalized. The load's datasheet or measurement governs.

#### Effects by Output Technology

**Relay outputs.** AC inductive loads are easier on contacts because current passes through zero every half cycle, which helps extinguish the arc. DC inductive loads sustain arcs because there is no current zero, so contact erosion and welding increase. Relay contact ratings are therefore published separately for resistive and inductive duty, with lower ratings for DC inductive loads. Standards use utilization categories such as AC-15 (AC electromagnetic loads) and DC-13 (DC electromagnets) for this purpose. Contact life is also reduced by faster cycling and higher inrush.

**Transistor outputs.** The spike appears across the output transistor. Many modules include an internal clamp (commonly a Zener or TVS arrangement), but it is rated for limited energy, and the energy that the clamp absorbs becomes heat in the module. The average power it must dissipate is:

$$P_{avg} = E \cdot f_{switch}$$

where $f_{switch}$ is the number of turn-off events per second. A coil that is acceptable at one switching per minute may overheat the clamp at several per second.

**Triac (AC solid-state) outputs.** An inductive load makes the current lag the voltage, so when the current reaches zero and the triac turns off, the voltage across it is not zero. The sudden voltage reapplied across the triac is a commutating $dV/dt$ event, and if it is too high the triac may fail to turn off or may re-trigger. Modules usually have an internal RC snubber that limits $dV/dt$ for modest inductive loads; large contactor coils may need an external RC or an interposing relay.

#### DC Coil Suppression Methods

| Method | Circuit | Drop-Out Time | Voltage Spike | Notes |
| --- | --- | --- | --- | --- |
| Flyback (freewheeling) diode | Diode across coil | Slowest | Lowest (about one diode drop beyond the rail) | Cheapest and most common; polarity-sensitive |
| Diode + Zener or TVS | Zener in series with the diode | Fast | Higher (supply + clamp voltage) | Choose clamp below the output's voltage rating |
| Diode + series resistor | Resistor in series with the diode | Moderate to fast | Higher (supply + $I_0R_s$) | Simple; clamp voltage varies with current |
| Bidirectional TVS or varistor across coil | Non-polarized | Fast | Set by clamp voltage | Works for any polarity; clamp is looser |
| RC snubber across coil | Series R and C | Moderate | Reduces and slows the spike | More common on AC; rarely sufficient alone on DC |

**Diode orientation depends on output type.** A *sinking* (NPN) output switches the load to the 0 V rail, with the coil connected between the positive supply and the output. A *sourcing* (PNP) output switches the load to the positive rail, with the coil connected between the output and 0 V.

- **Sinking output:** the cathode of the diode goes to the positive supply side of the coil and the anode to the output side. At turn-off, the output node rises to about the supply voltage plus $V_F$.
- **Sourcing output:** the cathode goes to the output side of the coil and the anode to the 0 V side. At turn-off, the output node falls to about $-V_F$ relative to 0 V.

A reversed diode conducts at turn-on and shorts the supply through the output, which can damage the module or blow the fuse.

For a diode alone, the clamp voltage across the coil is about $V_F$. When a Zener is added in series with the diode:

$$V_{clamp} \approx V_Z + V_F$$

and, for a sinking output, the voltage at the output terminal after turn-off is approximately:

$$V_{out,peak} \approx V_{supply} + V_Z + V_F$$

With a series resistor $R_s$ in the freewheeling path:

$$V_{out,peak} \approx V_{supply} + V_F + I_0R_s$$

The Zener clamp voltage (or the resistor-derived peak) plus the supply must stay comfortably below the output's maximum rated voltage; leave a margin appropriate to the manufacturer's rating and the application (for example, aim for at most about 80% of the rated maximum [Inference]).

Using a constant clamp voltage $V_c$, the time for current to decay to a fraction of $I_0$ is derived from the coil equation $L\,di/dt = -(V_c + iR)$:

$$i(t) = \frac{(V_c + I_0R)\,e^{-tR/L} - V_c}{R}$$

and the time to reach zero is:

$$t_{off} = \frac{L}{R}\ln\left(1 + \frac{I_0R}{V_c}\right)$$

**Example**

A 24 VDC solenoid valve is switched by a sinking transistor output. The coil has $R = 48\ \Omega$ and (sealed) $L = 0.2\ \text{H}$.

$$I_0 = \frac{24}{48} = 0.5\ \text{A}$$



$$\tau = \frac{L}{R} = \frac{0.2}{48} \approx 4.17\ \text{ms}$$



$$E = \frac{1}{2}(0.2)(0.5)^2 = 0.025\ \text{J} = 25\ \text{mJ}$$

Consider three suppression choices, comparing the time for the coil current to fall to 10% of $I_0$:

- **Diode only:** $t_{10\%} = \tau\ln(10) \approx 4.17 \times 2.303 \approx 9.6\ \text{ms}$
- **Diode + 48 Ω resistor:** $\tau_s = 0.2/96 \approx 2.08\ \text{ms}$, so $t_{10\%} \approx 4.8\ \text{ms}$
- **Diode + 15 V Zener:** $V_c \approx 15.7\ \text{V}$, so $t_{10\%} = \frac{L}{R}\ln\frac{V_c + I_0R}{V_c + 0.1I_0R} = 4.17\ \text{ms} \times \ln\frac{39.7}{18.1} \approx 3.3\ \text{ms}$

**Output**

| Method | Time to 10% of $I_0$ | Peak at Output Node (sinking) |
| --- | --- | --- |
| Diode only | about 9.6 ms | about 24.7 V |
| Diode + 48 Ω | about 4.8 ms | about 48.7 V |
| Diode + 15 V Zener | about 3.3 ms | about 39.7 V |

If the process requires the valve to close quickly (for example, for positioning or safety timing), the faster options are preferable, provided the output module's maximum voltage rating and clamp-energy rating allow it. If drop-out delay is unimportant, the plain diode gives the lowest stress on the module. Many modules rate the transistor at only slightly more than the nominal 24 V supply, so check the allowed turn-off voltage before choosing a Zener or resistor.

Because this analysis uses a fixed inductance, it is an approximation. Real solenoids also have eddy-current and armature-motion effects, and measured drop-out times usually differ.

#### Illustration: Flyback Diode Placement

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Flyback Diode on a Sinking Output (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Flyback Diode on a Sinking Output (svg_diagram)</text>
<text x="20" y="70" fill="currentColor">+24 V</text>
<line x1="80" y1="65" x2="400" y2="65" stroke="currentColor" stroke-width="2" />
<line x1="220" y1="65" x2="220" y2="110" stroke="currentColor" stroke-width="2" />
<rect x="200" y="110" width="40" height="80" fill="none" stroke="currentColor" stroke-width="2" />
<text x="190" y="155" text-anchor="end" fill="currentColor">Coil (L, R)</text>
<line x1="220" y1="190" x2="220" y2="250" stroke="currentColor" stroke-width="2" />
<line x1="340" y1="65" x2="340" y2="115" stroke="currentColor" stroke-width="2" />
<line x1="326" y1="115" x2="354" y2="115" stroke="currentColor" stroke-width="2" />
<polygon points="326,165 354,165 340,120" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="340" y1="165" x2="340" y2="250" stroke="currentColor" stroke-width="2" />
<text x="365" y="145" fill="currentColor">D1</text>
<line x1="220" y1="250" x2="340" y2="250" stroke="currentColor" stroke-width="2" />
<circle cx="220" cy="250" r="4" fill="currentColor" />
<text x="205" y="244" text-anchor="end" fill="currentColor">OUT node</text>
<line x1="220" y1="250" x2="220" y2="285" stroke="currentColor" stroke-width="2" />
<rect x="120" y="285" width="200" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="220" y="308" text-anchor="middle" fill="currentColor">Digital Output Module</text>
<text x="220" y="328" text-anchor="middle" fill="currentColor">Sinking transistor to 0 V</text>
<text x="430" y="100" fill="currentColor">ON: current flows +24 V, coil,</text>
<text x="430" y="118" fill="currentColor">transistor, 0 V. D1 is reverse biased.</text>
<text x="430" y="152" fill="currentColor">OFF: coil current recirculates</text>
<text x="430" y="170" fill="currentColor">OUT node, D1, +24 V, coil.</text>
<text x="430" y="204" fill="currentColor">OUT node is clamped near</text>
<text x="430" y="222" fill="currentColor">+24 V plus one diode drop.</text>
<text x="430" y="256" fill="currentColor">A reversed D1 shorts the supply</text>
<text x="430" y="274" fill="currentColor">when the output turns on.</text>
<text x="430" y="308" fill="currentColor">Mount D1 at the coil terminals.</text>
</svg>

#### Illustration: Coil Current Decay Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Coil Current Decay After Turn-Off (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Coil Current Decay After Turn-Off (svg_diagram)</text>
<line x1="60" y1="40" x2="60" y2="240" stroke="currentColor" stroke-width="2" />
<line x1="60" y1="240" x2="560" y2="240" stroke="currentColor" stroke-width="2" />
<line x1="60" y1="220" x2="560" y2="220" stroke="currentColor" stroke-width="1" stroke-dasharray="2 4" opacity="0.6" />
<text x="52" y="44" text-anchor="end" fill="currentColor">1.0</text>
<text x="52" y="224" text-anchor="end" fill="currentColor">0.1</text>
<text x="52" y="244" text-anchor="end" fill="currentColor">0</text>
<text x="20" y="140" fill="currentColor" transform="rotate(-90 20 140)">I / I0</text>
<text x="60" y="258" text-anchor="middle" fill="currentColor">0</text>
<text x="143" y="258" text-anchor="middle" fill="currentColor">2</text>
<text x="227" y="258" text-anchor="middle" fill="currentColor">4</text>
<text x="310" y="258" text-anchor="middle" fill="currentColor">6</text>
<text x="393" y="258" text-anchor="middle" fill="currentColor">8</text>
<text x="477" y="258" text-anchor="middle" fill="currentColor">10</text>
<text x="560" y="258" text-anchor="middle" fill="currentColor">12</text>
<text x="310" y="276" text-anchor="middle" fill="currentColor">Time after turn-off (ms)</text>
<polyline points="60,40 101.7,82.7 143.3,116.2 226.7,163.4 310,192.6 393.3,210.7 476.7,221.9 560,228.8" fill="none" stroke="currentColor" stroke-width="2" />
<polyline points="60,40 101.7,116.2 143.3,163.4 226.7,210.7 310,228.8 393.3,235.7 476.7,238.4 560,239.4" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="8 4" />
<polyline points="60,40 101.7,110.6 143.3,166 185,209.8 221.3,240 560,240" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="10 3 2 3" />
<line x1="330" y1="60" x2="370" y2="60" stroke="currentColor" stroke-width="2" />
<text x="378" y="64" fill="currentColor">Diode only (τ = 4.17 ms)</text>
<line x1="330" y1="82" x2="370" y2="82" stroke="currentColor" stroke-width="2" stroke-dasharray="8 4" />
<text x="378" y="86" fill="currentColor">Diode + 48 Ω resistor (τ = 2.08 ms)</text>
<line x1="330" y1="104" x2="370" y2="104" stroke="currentColor" stroke-width="2" stroke-dasharray="10 3 2 3" />
<text x="378" y="108" fill="currentColor">Diode + 15 V Zener (zero at about 3.9 ms)</text>
<text x="400" y="305" text-anchor="middle" fill="currentColor">Dotted line marks 10% of initial current: about 9.6 ms, 4.8 ms, and 3.3 ms respectively</text>
</svg>

#### AC Coil Suppression Methods

AC coils require non-polarized suppression because the polarity reverses every half cycle. A single diode does not work.

| Method | Description | Strengths | Limits |
| --- | --- | --- | --- |
| RC snubber across coil | A resistor and capacitor in series | Slows $dV/dt$ and reduces spike amplitude; no voltage clamp threshold | Adds reactive current when the load is energized; needs correct R and C |
| Varistor (MOV) across coil | Voltage-dependent resistor | Clamps spike amplitude; simple | Degrades with repeated surges; clamp voltage at surge current must stay below the output's peak voltage rating |
| Bidirectional TVS | Semiconductor clamp | Fast, precise clamp | Energy handling is limited; cost |
| RC + MOV combination | Snubber plus clamp | Handles both $dV/dt$ and amplitude | More components |

[Inference] A commonly used starting point for small AC coils is a series RC of roughly 47–120 Ω with 0.047–0.22 µF, rated for the line voltage. Manufacturer-supplied snubber modules that clip onto a specific contactor are usually preferable. Always confirm the result with an oscilloscope.

A snubber capacitor draws reactive current from the supply whenever the coil is energized:

$$I_{C} \approx \frac{V}{X_C}, \qquad X_C = \frac{1}{2\pi fC}$$

**Example**

A 0.1 µF snubber across a 230 VAC, 60 Hz coil:

$$X_C = \frac{1}{2\pi(60)(0.1\times10^{-6})} \approx 26.5\ \text{k}\Omega, \qquad I_C = \frac{230}{26{,}500} \approx 8.7\ \text{mA}$$

**Output**

- The snubber adds about 8.7 mA to the output's current while the load is on. This is small but should be included in the point's budget.
- Because the snubber is across the coil rather than across the output, it does not create leakage that could hold the coil on when the output is off.

By contrast, a capacitor placed across the *output contacts or output terminals* (a contact-protection RC) does provide a leakage path when the output is off. For example, 0.022 µF at 230 VAC, 60 Hz gives $X_C \approx 120.6\ \text{k}\Omega$ and about 1.9 mA of leakage. A low-power coil or LED indicator in series with this path may stay partially energized. Use a load-side suppressor wherever possible.

A varistor must have a continuous working voltage above the highest expected line voltage (a margin of roughly 10–20% is typical [Inference]) and a clamp voltage, at the expected surge current, below the output device's rated peak voltage.

#### Placement and Wiring Practice

- Mount suppression directly across the load terminals, with the shortest possible leads. Suppression at the PLC terminal block does not protect the long cable between the PLC and the load from radiating the spike.
- Keep inductive load wiring (and its return) separated from analog and communication cabling, using the manufacturer's and standard installation guidance.
- Do not share a supply common between sensitive electronics and heavy inductive loads without filtering or segregation.
- Some solenoid valves and relays have integrated diodes or varistors and LED indicators. A built-in diode is polarized, so reversing the supply connection can short the supply. A built-in indicator can add a small continuous current or leakage-related effect.
- Avoid suppressing the same coil with several redundant devices unless the combined behavior is verified.

#### Interposing Relays, Contactors, and Motors

Do not connect motors or large coils directly to PLC outputs. Drive a contactor or interposing relay coil with the PLC output, and let the contacts switch the load. Suppress the interposing relay coil (diode for DC, RC or MOV for AC). Where the interposing relay switches an inductive load, protect its contacts as well, because contact ratings for inductive and DC duty are lower than resistive ratings.

---

### Capacitive Loads

#### Common Sources

- Input stages of LED drivers, switching power supplies, and DC-DC converters (bulk and EMI-filter capacitors)
- Electronic ballasts and some low-power LED lamps
- Frequency drive control inputs and other electronic loads with input filters
- Long shielded or multicore cable runs (distributed capacitance)
- Capacitor-based filters and some surge-suppression networks

#### Inrush Physics

The current into a capacitor is:

$$i = C\frac{dv}{dt}$$

Switching an uncharged capacitor $C$ onto a stiff supply $V$ through a total series resistance $R_{path}$ (wiring, output on-resistance, and capacitor ESR) produces an initial peak of:

$$I_{peak} \approx \frac{V}{R_{path}}$$

and a decaying current:

$$i(t) = \frac{V}{R_{path}}\,e^{-t/(R_{path}C)}$$

The energy lost in the series path while charging from zero is:

$$E_{loss} = \frac{1}{2}CV^2$$

independent of the value of $R_{path}$. If a transistor output enters current limit at $I_{lim}$, the charging time is approximately:

$$t_{charge} \approx \frac{CV}{I_{lim}}$$

and the dissipated energy is again about $\frac{1}{2}CV^2$, now concentrated in the output transistor, which raises its junction temperature.

**Example**

A 24 VDC converter has a 470 µF input capacitance and a total series path of 0.5 Ω (output on-resistance, wiring, and capacitor ESR). It is switched by a transistor output rated at 0.5 A with a short-circuit limit of 1 A.

$$I_{peak} \approx \frac{24}{0.5} = 48\ \text{A}$$



$$\tau = RC = 0.5 \times 470\times10^{-6} = 235\ \mu\text{s}$$



$$E_{loss} = \frac{1}{2}(470\times10^{-6})(24)^2 \approx 0.135\ \text{J}$$



$$t_{charge} \approx \frac{(470\times10^{-6})(24)}{1} \approx 11.3\ \text{ms}$$

**Output**

- Without current limiting, a 48 A peak far exceeds a 0.5 A output's rating and may exceed its surge rating.
- With current limiting active, the output behaves as a 1 A current source for about 11 ms and dissipates about 0.135 J. A single event may be tolerable, but repeated cycling can overheat the module.
- If the module treats this as a short circuit, it may latch off or retry repeatedly. Behavior varies by manufacturer.
- Converters with constant-power behavior can fail to start properly while the output is in current limit. [Inference] This depends on the converter's undervoltage-lockout and soft-start design.

#### Effects by Output Technology

**Transistor outputs.** High peak current may trigger short-circuit detection, current limiting, or thermal shutdown. The surge rating (a peak current and duration the output can tolerate) must exceed the load's inrush.

**Relay outputs.** Contacts tolerate brief peaks better than semiconductors, but very high inrush can weld contacts. Relay datasheets specify limits for lamp, ballast, or capacitive loads (for example, tungsten and electronic-ballast ratings) separately from resistive loads.

**Triac outputs.** Many AC solid-state outputs use zero-cross turn-on, which switches near the zero of the supply voltage. This generally reduces inrush into capacitive loads and is also helpful for resistive loads. [Inference] For inductive loads such as transformers, zero-cross switching can worsen magnetizing inrush, so check the manufacturer's recommendations.

#### Cable Capacitance and Leakage

Long cable runs have distributed capacitance between conductors. On AC systems this can couple enough current to partially energize a sensitive load, or to create a voltage on an output that is switched off. A rough illustrative value is on the order of 100 pF per meter (varies widely with cable construction [Unverified]). For 100 m, $C \approx 10\ \text{nF}$, which at 230 VAC, 60 Hz gives $X_C \approx 265\ \text{k}\Omega$ and a leakage-type current of about 0.87 mA. This is small, but it matters for low-power loads and high-impedance inputs.

If an AC output leaves a load partly energized through leakage, a bleeder (shunt) resistor across the load can help:

$$R_{bleed} < \frac{V_{dropout}}{I_{leak}}$$

where $V_{dropout}$ is the load's maximum drop-out voltage and $I_{leak}$ is the leakage current. Verify that the resistor's power dissipation, $P = V^2/R_{bleed}$, is acceptable and that the extra load current stays above the module's minimum load current.

#### Mitigation Techniques

| Technique | How It Helps | Considerations |
| --- | --- | --- |
| Interposing relay | Output drives a coil; contacts switch the capacitive load | Check contact rating for capacitive or electronic-ballast loads |
| NTC thermistor in series | High resistance when cold limits inrush; resistance falls as it heats | Recovery time after a power cycle; steady-state dissipation |
| Series resistor | Simple limit: $R_{series} \ge V/I_{limit} - R_{path}$ | Continuous voltage drop and power loss at full load |
| Soft-start or active inrush limiter in the load | Eliminates the surge at the source | Requires load support |
| Electronic circuit protector with capacitive-load handling | Active current limiting rides through charging | Selection must match the capacitance and trip settings |
| Staggered turn-on | Avoids simultaneous inrush from multiple loads | Needs programming |
| Higher surge-rated module | Matches hardware to the load | Cost |

A pure series resistor is rarely ideal. For the example above, limiting inrush to 2 A would require $R_{series} \ge 24/2 - 0.5 = 11.5\ \Omega$. At a 0.4 A load, this drops about 4.6 V and dissipates about 1.8 W continuously, which is usually unacceptable. A thermistor, soft-start, or interposing relay is a better choice.

---

### Mixed and Special Loads

- **Valves with integrated electronics.** Manifold and valve-island solenoids may include LEDs, diodes, and driver ICs. They behave like a combination of inductive and small capacitive or leakage loads, and their manufacturer specifies compatible output types.
- **PWM and fast-switched coils.** Proportional valves and similar devices may need PWM at hundreds of hertz or more. Standard digital outputs are often limited to low switching frequencies, and fast recirculation changes the clamp-energy and heating budget ($P_{avg} = E \cdot f_{switch}$). Use a module designed for PWM or a dedicated driver. [Inference] Standard relay outputs are generally not suitable for PWM because of contact wear.
- **LED indicators and low-power loads on AC outputs.** Off-state leakage from a triac output can keep small loads dimly lit; use a bleeder or a relay output.
- **Electronic loads with both inductive and capacitive input filters.** Consider both turn-on inrush and turn-off behavior, and check the load manufacturer's switching recommendations.

---

### Selection Workflow

```mermaid
flowchart TD
    A["Identify load: inductive, capacitive, or mixed"] --> B{"Load type"}
    B -- "Inductive DC coil" --> C["Select flyback diode, diode plus Zener or TVS, or diode plus resistor"]
    B -- "Inductive AC coil" --> D["Select RC snubber, MOV, or bidirectional TVS"]
    B -- "Capacitive or electronic load" --> E["Determine inrush peak and duration"]
    C --> F{"Drop-out time acceptable and spike below output voltage rating?"}
    F -- "No" --> G["Adjust Zener or resistor value, or use interposing relay"]
    F -- "Yes" --> H["Check clamp energy and switching frequency against output rating"]
    D --> H
    G --> F
    E --> I{"Inrush within output surge rating and current-limit behavior?"}
    I -- "No" --> J["Add inrush limiting, soft-start, staggering, or interposing relay"]
    I -- "Yes" --> H
    J --> I
    H --> K{"Within module and per-point ratings after temperature derating?"}
    K -- "No" --> L["Use interposing relay or contactor, or a higher-rated module"]
    K -- "Yes" --> M["Install suppression at the load, verify polarity, measure, and document"]
    L --> H
```

---

### Programming Considerations

#### Enforcing a Minimum Off-Time for an Inductive Load

Rapid re-energizing of a coil increases heating, contact wear, and clamp dissipation. A minimum off-time guard limits the switching rate:

```iecst
(* tOffGuard is a TON instance; timer syntax varies by platform *)
tOffGuard(IN := NOT Q_Coil, PT := T#500ms);

(* Q_Coil can be re-energized only after 500 ms off, but stays on once energized *)
Q_Coil := cmdCoil AND (tOffGuard.Q OR Q_Coil);
```

#### Staggering Capacitive Load Energization

```iecst
(* Energize several LED drivers with a small delay between them to avoid a combined inrush *)
tDlyB(IN := cmdGroup, PT := T#100ms);
tDlyC(IN := cmdGroup, PT := T#200ms);

Q_DriverA := cmdGroup;
Q_DriverB := tDlyB.Q;
Q_DriverC := tDlyC.Q;
```

#### Counting Switching Cycles for Maintenance

Relay contact life and clamp stress depend on the number of operations. A counter supports predictive replacement:

```iecst
(* rtCmd is an R_TRIG instance; names are illustrative *)
rtCmd(CLK := cmdValve);
IF rtCmd.Q THEN
    cycleCount := cycleCount + 1;
END_IF;

IF cycleCount >= CYCLE_LIMIT THEN
    alarmContactWear := TRUE;
END_IF;
```

#### Using Diagnostics

If the module reports short-circuit, overload, or over-temperature faults per channel or group, map those bits to alarms. Capacitive loads that trip short-circuit protection at turn-on often show up this way. The tag names and data layout are vendor-specific.

---

### Verification and Measurement

- **Oscilloscope at the output terminals.** Capture the turn-off voltage with and without the load connected. Use a probe and bandwidth suited to the voltage, and follow site safety procedures for live measurements.
- **Inrush current.** Use a current probe or a small series shunt and capture the turn-on waveform with single-shot triggering.
- **Drop-out and pull-in times.** Compare measured valve or contactor timing with the process requirement after adding suppression.
- **Leakage voltage.** A high-impedance meter on a disconnected output can read a "phantom" voltage that disappears when a load is connected. Measure with the real load or a representative resistor.
- **Temperature.** After commissioning, check module and enclosure temperatures under worst-case switching rates.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Transistor output fails shorted (load stays on) | Unsuppressed inductive spike or excessive clamp energy | Replace the module or channel, add a diode or TVS at the coil, and recheck switching frequency |
| Output works but module overheats | High-frequency switching of inductive loads exceeds clamp dissipation | Reduce switching rate, add external suppression, or use a driver designed for the duty |
| Relay contacts stuck closed or pitted | DC inductive arcing or capacitive and lamp inrush | Add load-side suppression, use a relay rated for the load type, or add inrush limiting |
| Solenoid valve closes slowly after a diode is added | Plain diode extends decay time | Use diode plus Zener or diode plus resistor, within the output's voltage rating |
| Supply shorts or fuse blows when the output turns on | Flyback diode installed backwards | Check diode orientation for the output type (sinking or sourcing) |
| Output trips short-circuit protection at turn-on | Capacitive load inrush | Add soft-start, a series thermistor, or an interposing relay |
| Random PLC resets or erratic I/O when a coil switches | Radiated or conducted switching noise | Suppress at the load, separate cabling, and review grounding |
| AC load glows or stays energized when off | Off-state leakage or cable coupling | Add a bleeder resistor, or use a relay output |
| Contactor chatters or drops out at turn-on | Supply droop from inrush of other loads | Stagger energization and check supply capacity |
| Triac output fails to turn off an inductive load | Commutating $dV/dt$ too high | Add an appropriately sized RC snubber or use an interposing relay |

---

### Common Design Mistakes

1. Assuming the module's internal clamp is sufficient for every coil, regardless of inductance, current, or switching frequency.
2. Installing a flyback diode backwards, or using one on an AC coil.
3. Choosing a Zener or resistor value that pushes the output node above the module's voltage rating.
4. Placing suppression at the PLC terminals instead of at the load.
5. Ignoring lamp, LED driver, or power supply inrush when checking current ratings.
6. Putting a capacitor across an AC output and then being surprised by off-state leakage.
7. Using a relay output for fast PWM or high-frequency switching of inductive loads.
8. Driving motors or large contactors directly from PLC outputs.
9. Forgetting that DC inductive loads are harder on relay contacts than AC inductive loads.
10. Not verifying the result with measurement.

---

### Design Checklist

1. Identify each load as resistive, inductive, capacitive, or mixed, and record voltage, steady current, and inrush.
2. For inductive loads, calculate $E = \frac{1}{2}LI_0^2$, $\tau = L/R$, and $P_{avg} = E \cdot f_{switch}$.
3. Compare with the output's inductive-load rating, internal clamp specifications, and allowed switching frequency.
4. Choose suppression: diode, diode plus Zener or resistor, or TVS for DC; RC, MOV, or TVS for AC.
5. Confirm the resulting voltage spike stays below the output's rated voltage with margin.
6. Check that drop-out time meets the process requirement.
7. For capacitive loads, calculate $I_{peak}$ and compare with the surge rating, current limit, and short-circuit behavior.
8. Add inrush limiting, soft-start, staggering, or an interposing relay as needed.
9. Verify diode polarity for sinking or sourcing outputs.
10. Install suppression at the load with short leads.
11. Include snubber reactive current and leakage in the output current budget.
12. Verify by oscilloscope and current measurement, and document the final values on the drawings.

**Conclusion**

Inductive loads threaten outputs with turn-off voltage spikes and sustained contact arcs, while capacitive loads threaten them with turn-on current surges. Successful design starts by quantifying each load's stored energy or inrush, comparing it with the module's clamp, surge, and switching-frequency ratings, and then adding the right suppression or limiting at the load. Where the load exceeds what the output can handle, an interposing relay or contactor is the safe answer. Measurements at commissioning confirm that the real behavior matches the calculation, and the module and load datasheets remain the authority for exact limits.

**Related Topics**

- Output current ratings and fusing
- Relay, triac, and transistor output characteristics
- Sinking and sourcing output wiring
- Interposing relays and solid-state relays
- Output diagnostics and short-circuit detection
- Contactor and motor starter control circuits
- Surge suppression, grounding, and EMC practice in control panels
- PWM and high-speed outputs
- Lamp and LED load handling