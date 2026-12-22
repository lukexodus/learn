## Noise, Filtering, and Shield Termination


### Overview

Analog signals in a PLC system are small, continuous quantities that carry information in their amplitude. Any unwanted electrical disturbance that adds to the signal is **noise**, and it appears directly as measurement error. A 4-20 mA signal across a 250 Ω shunt spans only 4 V, and a thermocouple signal spans only a few tens of millivolts, so even a small amount of interference can represent a visible fraction of the span.

Three disciplines work together to protect analog signals:

- **Noise control** identifies the sources, coupling mechanisms, and paths by which interference reaches the signal, and reduces it at the source and along the path.
- **Filtering** removes noise components from the signal using analog circuits, module digital filters, and program-level filters, at the cost of added delay.
- **Shield termination** uses a conductive cable shield, connected to a reference at the correct point or points, to divert interference away from the signal conductors.

No single technique is sufficient. Filtering cannot remove aliased noise after sampling, shielding does not help if the shield is terminated incorrectly, and software averaging cannot repair a ground loop. The most reliable installations apply good cable selection and routing first, correct shield termination and grounding second, hardware filtering third, and software filtering last.

**Key Points**

- Noise is best prevented at the source and along the cable path; filtering is a remedy of last resort, not a first choice.
- Twisted pairs, shielding, and differential or isolated inputs address different coupling mechanisms and are complementary.
- Shield termination method (one end, both ends, or hybrid) depends on the frequency of the interference and the grounding system.
- Every filter trades noise reduction for response speed and, in digital filters, sometimes for resolution.
- Behavior and recommendations vary by installation, module design, and local standards; always confirm with the module documentation and site grounding practice.

```mermaid
flowchart LR
    A["Noise source: VFD, contactor, welder, radio, power cable"] --> B["Coupling path: conductive, capacitive, inductive, radiated"]
    B --> C["Victim: analog signal cable and input"]
    C --> D["Defenses along the path"]
    D --> D1["Separation and routing"]
    D --> D2["Twisted pair and shielded cable"]
    D --> D3["Shield termination and grounding"]
    D --> D4["Differential or isolated input"]
    D --> D5["Analog, module, and software filtering"]
    D1 --> E["Clean measurement in the PLC"]
    D2 --> E
    D3 --> E
    D4 --> E
    D5 --> E
```

### Noise Fundamentals

#### Types of Noise

| Noise type | Origin | Character |
| --- | --- | --- |
| Thermal (Johnson) noise | Random motion of charge carriers in resistances | Broadband, low level, proportional to resistance and temperature |
| Shot noise | Discrete nature of current flow in semiconductors | Broadband, increases with current |
| Flicker (1/f) noise | Semiconductor and resistor imperfections | Dominant at low frequencies, relevant to DC and slow signals |
| Quantization noise | ADC rounding to discrete codes | Limited to about ±0.5 LSB |
| Power-line interference | Mains wiring and equipment at 50 Hz or 60 Hz and harmonics | Narrowband, large amplitude in poorly protected installations |
| Switching noise | Variable frequency drives, switch-mode supplies, relay and contactor coils | Broadband bursts, kilohertz to megahertz components |
| Radio-frequency interference (RFI) | Radio transmitters, handheld radios, wireless devices | High frequency, can be demodulated by nonlinear input stages |
| Electrostatic discharge (ESD) | Static charge release | Very fast, high-amplitude transient |
| Ground-loop noise | Potential differences between ground points | Often power-frequency, may be steady or machine-dependent |

#### Internal Versus External Noise

**Internal noise** arises inside the sensor, transmitter, and input module (thermal, shot, flicker, quantization, reference noise). It sets the lowest achievable noise floor and is addressed through component selection, filtering, and oversampling.

**External noise** arrives from the surrounding environment by coupling. It is usually larger than internal noise in industrial plants and is the main concern of installation practice.

#### Thermal Noise Estimate

The root-mean-square thermal noise voltage across a resistance is:

$$V_{n} = \sqrt{4 k_B T R \,\Delta f}$$

where $k_B$ is Boltzmann's constant ($1.38\times10^{-23}$ J/K), $T$ is absolute temperature in kelvin, $R$ is resistance in ohms, and $\Delta f$ is the noise bandwidth in hertz.

**Example**

A 10 kΩ source resistance at 300 K measured over a 1 kHz bandwidth:

$$V_{n} = \sqrt{4 \times 1.38\times10^{-23} \times 300 \times 10000 \times 1000} \approx 0.41\ \mu\text{V (rms)}$$

This is far below typical external interference, but it illustrates why high source impedance and wide bandwidth both increase noise, and why narrowing the bandwidth with a filter reduces it.

#### Signal-to-Noise Ratio

$$SNR_{dB} = 20 \log_{10}\left(\frac{V_{signal,rms}}{V_{noise,rms}}\right)$$

**Example**

A signal of 1.0 V rms with 10 mV rms of noise:

$$SNR_{dB} = 20 \log_{10}\left(\frac{1.0}{0.010}\right) = 40\ \text{dB}$$

Noise of 10 mV on a 4 V span is 0.25 percent of span, which is comparable to or worse than the accuracy of a good analog module.

### Coupling Mechanisms

Noise reaches a signal circuit by four mechanisms. Identifying which one is active determines the correct remedy.

#### Conductive (Common-Impedance) Coupling

Two circuits share a conductor, so current from one circuit creates a voltage drop that appears in the other. Typical cases are shared return conductors, shared power supplies, and ground loops.

$$V_{noise} = I_{interferer} \times Z_{shared}$$

**Remedy:** separate returns, star-point grounding, isolation, and differential inputs.

#### Capacitive (Electric Field) Coupling

A changing voltage on a nearby conductor couples through the stray capacitance between conductors. The injected current is:

$$I_{n} = C_{stray} \frac{dV}{dt}$$

The coupling is strongest for fast edges (such as VFD output switching) and high-impedance signal circuits, because the injected current develops a larger voltage across a higher impedance.

**Example**

A VFD output with a 5 V/ns... edge is not typical of field cabling; consider a more representative case: a power conductor switching 600 V in 200 ns couples through 5 pF of stray capacitance.

$$I_{n} = 5\times10^{-12} \times \frac{600}{200\times10^{-9}} = 15\ \text{mA (peak, during the edge)}$$

Into a 250 Ω input shunt, this would momentarily produce a voltage spike of several volts if it flowed entirely through the shunt. In practice, cable shielding diverts most of this current to ground before it reaches the signal conductors. [Inference: the actual peak depends on edge shape, the capacitance of the specific cable arrangement, and the filtering present.]

**Remedy:** shielding, increased separation, lower-impedance signal circuits (current loops rather than voltage), and filtering.

#### Inductive (Magnetic Field) Coupling

A changing current in a nearby conductor produces a magnetic field that induces a voltage in any loop it passes through. The induced voltage is:

$$V_{n} = M \frac{dI}{dt}$$

where $M$ is the mutual inductance between the interfering circuit and the victim loop. The induced voltage is proportional to the area of the victim loop, which is why keeping signal conductors close together (twisted pairs) reduces pickup.

**Remedy:** twisted pairs, minimizing loop area, separation from high-current conductors, steel conduit or magnetic shielding for low-frequency fields. A conventional foil or braid shield is not effective against low-frequency magnetic fields, because it does not carry enough shield current to cancel them unless the shield forms a low-impedance path in which induced shield current flows [Inference: effectiveness depends on termination and frequency].

#### Radiated (Electromagnetic) Coupling

High-frequency electromagnetic waves from radio transmitters and wireless devices are picked up by cables and wiring acting as antennas. Cables near the quarter-wavelength of the interfering signal are particularly efficient antennas.

**Remedy:** shielding with a continuous 360-degree termination, ferrite cores, capacitor filtering at the input, and enclosed metal cabinets.

#### Summary of Coupling and Remedies

| Mechanism | Dominant frequency range | Primary countermeasures |
| --- | --- | --- |
| Conductive | DC to kHz | Isolation, separate returns, single-point grounding, differential inputs |
| Capacitive | kHz to MHz | Shielding, separation, low-impedance signaling, filtering |
| Inductive | Power frequency and harmonics to kHz | Twisted pair, small loop area, separation, steel conduit |
| Radiated | Above roughly tens of MHz | Shielding, 360-degree termination, ferrites, input capacitors |

### Common-Mode and Normal-Mode Noise

**Normal-mode (differential-mode) noise** appears between the two signal conductors, adding directly to the signal. It cannot be distinguished from the signal by a differential input and must be removed by filtering.

**Common-mode noise** appears equally on both conductors relative to ground. A differential input rejects it according to its common-mode rejection ratio (CMRR):

$$V_{error} = \frac{V_{cm}}{CMRR}$$

Common-mode noise can be converted into normal-mode noise by any imbalance in the circuit, such as unequal source impedances, unequal conductor capacitance, or an unbalanced filter. The conversion is the reason cable and filter balance matter.

**Example**

A module has a CMRR of 90 dB at 60 Hz (a ratio of about 31,600:1). A 10 V rms common-mode disturbance at 60 Hz produces:

$$V_{error} = \frac{10}{31600} \approx 0.32\ \text{mV rms}$$

With 250 Ω of added source impedance imbalance between the two inputs, the effective CMRR can be substantially lower than the datasheet figure. [Unverified: the degradation depends on the input impedance of the module and the actual imbalance; consult the module datasheet.]

### Cable Selection and Routing

#### Twisted Pair

Twisting the two conductors of a pair makes both conductors occupy, on average, the same position relative to an interfering field. The noise induced in each small twisted loop alternates in polarity between adjacent twists, so the contributions cancel. More twists per unit length give better rejection of magnetic fields.

#### Shielded Cable

A conductive shield surrounds the conductors and diverts capacitively coupled and radiated interference to the shield termination, rather than letting it reach the signal conductors.

| Shield type | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Aluminum-polyester foil with drain wire | Foil layer with an uninsulated drain conductor | 100 percent coverage, light, low cost, good at high frequency | Fragile, drain wire is a pigtail with higher inductance at termination |
| Copper braid | Woven strands, typically 70 to 95 percent coverage | Mechanically rugged, lower DC and low-frequency resistance, better for flexing | Gaps reduce high-frequency shielding, heavier |
| Foil plus braid (combination) | Both layers | Best overall shielding performance | Higher cost, larger diameter |
| Individually shielded pairs plus overall shield | Each pair has its own foil, plus an overall shield | Reduces crosstalk between pairs in multipair cables | Cost, size |

[Unverified] Coverage percentages and performance vary by manufacturer; consult the cable datasheet.

#### Multipair Cable Practices

- Use individually shielded pairs for analog signals when several analog signals share a multipair cable, to limit pair-to-pair crosstalk.
- Do not mix analog signals with digital or power signals in the same multipair cable.
- Use a separate twisted pair for each signal and its return rather than sharing returns between signals.

#### Separation and Routing

The coupling decreases as the distance between the noise source and the signal cable increases.

| Practice | Description |
| --- | --- |
| Segregation | Run analog cables in separate trays or conduits from power, motor, and VFD cables |
| Minimum separation | Many standards and manufacturers give guideline distances that grow with the power level; follow the applicable guideline (for example those in the manufacturer's installation manual) |
| Crossing | Cross power and signal cables at 90 degrees to minimize coupled length |
| Grounded metal separators | A grounded metal tray divider reduces coupling between categories |
| Cable length | Keep the parallel run next to noise sources as short as possible |
| VFD output cables | Use shielded VFD cable and keep sensor cables well away from the motor leads |
| Steel conduit | Provides magnetic and electric shielding when continuous and properly grounded |

[Unverified] Specific separation distances differ between standards (for example the IEC 61000-5-2 and EN 50174 families, TIA, and manufacturer guides) and depend on the cable categories and the length of the parallel run. Verify the distances in the applicable documents.

```mermaid
flowchart TD
    A["Cable categories"] --> B["Power: mains, motor leads, VFD outputs"]
    A --> C["Control: relay and contactor wiring, discrete I/O"]
    A --> D["Analog and low-level: 4-20 mA, thermocouple, RTD, bridge"]
    A --> E["Communications: fieldbus and Ethernet"]
    B --> F["Most disturbing: segregate from all others"]
    D --> G["Most sensitive: shielded twisted pair, separate tray or conduit"]
    C --> H["Moderate: separate from power and analog where practical"]
    E --> I["Use cable specified for the protocol; keep apart from power"]
```

### Shield Termination and Grounding

#### What a Shield Does

A shield acts as an electrostatic screen. Capacitively coupled interference currents flow into the shield and must be carried to a reference (usually ground) through the shield termination. If the shield is not connected to anything, it simply becomes a floating conductor that can increase capacitive coupling between the signal conductors and the interference source. A shield is therefore effective only when it is terminated correctly.

At high frequencies, the shield also reflects and absorbs electromagnetic waves. The effectiveness against radiated noise improves with a continuous, low-impedance 360-degree connection at the termination point.

#### Ground Loops and the Shield

If the shield is connected to ground at both ends and the two ground points are at different potentials, a ground loop current flows along the shield:

$$I_{shield} = \frac{V_{gnd}}{R_{shield} + R_{ground\ paths}}$$

Part of this current can couple into the signal conductors by the transfer impedance of the cable, which is why a poorly terminated, double-grounded shield can add power-frequency noise at the signal.

#### Termination Strategies

##### One-End (Single-Point) Termination

The shield is connected to ground at one end only, typically at the PLC panel end (the receiver end).

- **Advantages:** prevents low-frequency ground-loop current from flowing in the shield; effective against low-frequency capacitive coupling.
- **Disadvantages:** the open end of the shield acts like an antenna at higher frequencies (roughly when cable length approaches a significant fraction of a wavelength of the interference). Shielding effectiveness against radio frequency interference is reduced.

One-end termination is the most common recommendation for low-frequency analog signals such as 4-20 mA, thermocouple, and RTD wiring, when the end point is at the receiving panel [Inference: confirm with the manufacturer's installation guide, since some devices specify the opposite end or a specific terminal].

##### Both-End Termination

The shield is connected to ground at both ends.

- **Advantages:** good shielding at high frequency and against radiated noise; the shield provides a defined low-impedance path for interference.
- **Disadvantages:** forms a ground loop in the shield circuit when a potential difference exists between the two ends, and the resulting shield current can introduce noise at low frequency.

Both-end termination works well when the two ground points are at nearly the same potential, such as within the same equipotential-bonded structure or when a heavy parallel bonding conductor (equipotential conductor) runs alongside the cable to keep the ground potential difference small.

##### Hybrid Termination

One end of the shield is connected directly to ground, and the other end is connected to ground through a capacitor (typically a small high-voltage ceramic capacitor).

- At low frequencies (power frequency), the capacitor presents a high impedance, so the shield acts as one-end terminated and no low-frequency loop current flows.
- At high frequencies, the capacitor presents a low impedance, so the shield acts as both-end terminated and gives good RF shielding.

The capacitor impedance is:

$$Z_C = \frac{1}{2\pi f C}$$

**Example**

A 10 nF capacitor at 60 Hz and at 10 MHz:

$$Z_{C,60\,Hz} = \frac{1}{2\pi \times 60 \times 10\times10^{-9}} \approx 265\ \text{k}\Omega$$



$$Z_{C,10\,MHz} = \frac{1}{2\pi \times 10\times10^{6} \times 10\times10^{-9}} \approx 1.6\ \Omega$$

At 60 Hz the capacitor effectively blocks loop current, while at 10 MHz it behaves almost like a direct connection.

[Unverified] Some PLC modules and terminal blocks provide a built-in capacitor-coupled shield terminal. Use the manufacturer's provision where it exists. Select the capacitor voltage rating to withstand the expected ground potential difference and fault conditions, and observe safety requirements.

#### Comparison of Termination Strategies

| Criterion | One end | Both ends | Hybrid |
| --- | --- | --- | --- |
| Low-frequency ground-loop current in shield | None | Possible | None |
| Protection against capacitive coupling | Good | Good | Good |
| Protection against high-frequency and RF noise | Limited | Good | Good |
| Dependence on equipotential bonding | Low | High | Moderate |
| Complexity | Low | Low | Moderate |
| Typical use | Low-frequency analog signals, plant with ground potential differences | Equipotentially bonded installations, high-frequency environments | Mixed environments, long cables with both LF and RF concerns |

```mermaid
flowchart TD
    A["Select shield termination"] --> B{"Is ground potential difference between ends small, or is a bonding conductor installed?"}
    B -->|"Yes"| C{"High-frequency or RF noise present?"}
    B -->|"No or unknown"| D{"High-frequency or RF noise present?"}
    C -->|"Yes"| E["Both-end termination"]
    C -->|"No"| F["One-end termination or both-end with bonding"]
    D -->|"Yes"| G["Hybrid termination: direct at one end, capacitor at the other"]
    D -->|"No"| H["One-end termination at the receiver end"]
    E --> I["Verify performance by measurement"]
    F --> I
    G --> I
    H --> I
```

#### Termination Quality

How the shield is connected matters as much as which ends are connected.

- **Use the shortest possible connection.** The drain wire (pigtail) has inductance, roughly 1 µH per meter in typical wiring [Inference: approximate value], which gives an impedance of $2\pi f L$ that grows with frequency. A pigtail of 10 cm at 100 MHz presents a significant impedance, which defeats shielding at high frequencies.

$$Z_{L} = 2\pi f L$$

**Example**

A 10 cm pigtail with an estimated 0.1 µH of inductance:

$$Z_{L,1\,MHz} = 2\pi \times 10^{6} \times 0.1\times10^{-6} \approx 0.63\ \Omega$$



$$Z_{L,100\,MHz} = 2\pi \times 10^{8} \times 0.1\times10^{-6} \approx 63\ \Omega$$

At 100 MHz the pigtail impedance is large enough to let interference bypass the shield.

- **Prefer 360-degree clamps** for high-frequency work. Cable glands with shield contact, EMC clamps, and shield bus bars that make a full circumferential connection are better than a drain-wire pigtail.
- **Do not break the shield at intermediate terminals.** When the cable passes through a junction box, connect the shield through (shield to shield) and keep it insulated from the box or ground, unless that is the designated ground point. Intermediate junctions should preserve shield continuity.
- **Do not use the shield as a signal conductor** or as a power or return path.
- **Terminate at a clean, low-impedance ground**, usually the panel's instrument or functional earth bar, rather than a noisy power ground.
- **Use unplated surfaces or provide a conductive contact** at metal mounting points; paint and anodizing prevent a good connection.
- **Insulate the unterminated end.** At the floating end of a one-end-terminated shield, cut the drain wire back, insulate it, and prevent contact with any grounded metal or terminal.

#### Grounding of Cabinet and Signal References

| Ground type | Purpose |
| --- | --- |
| Protective earth (PE) | Personnel safety and fault current path |
| Functional earth (FE) or instrument ground | Reference for shields and noise diversion |
| Signal common (analog ground) | Reference for the measurement circuit |

Practices for the reference system:

- Provide a single-point connection between analog common and the panel functional earth where the module manufacturer recommends it.
- Bond the panel, enclosure, and DIN rails to the plant ground with short, wide, low-inductance connections (flat braid or wide strap rather than a long round wire).
- Keep the PE and FE connections distinct in the panel but bonded at a defined single point according to the site standard.
- Do not connect an analog common to a noisy power ground to remove an offset; address the underlying cause.
- Use equipotential bonding conductors alongside long cable runs between structures, which allows both-end shield termination without large loop currents.

[Unverified] Grounding requirements are governed by site standards, local electrical codes, and manufacturer recommendations. Safety grounding must never be compromised for noise reasons.

#### Shield Termination at Field Devices

- Many field transmitters and sensors have a shield or housing terminal. Do not ground the shield at the sensor end when the receiver end is the designated termination point, unless the instrument manual specifies otherwise.
- For grounded thermocouple junctions, a shield also grounded at the sensor end can create a ground loop through the thermocouple. Use ungrounded junctions or isolated inputs where this is a concern.
- For sensors with grounded housings mounted on vibrating or electrically noisy equipment, review the sensor manufacturer's recommendation and consider isolation.

### Filtering

#### Where Filtering Is Applied

```mermaid
flowchart LR
    A["Field signal with noise"] --> B["Input RC or LC filter in module or terminal block"]
    B --> C["Anti-aliasing filter before ADC"]
    C --> D["ADC sampling"]
    D --> E["Module digital filter: notch, sinc, averaging"]
    E --> F["PLC program filter: averaging, low-pass, median"]
    F --> G["Control logic and display"]
```

#### Analog Filtering

##### First-Order RC Low-Pass Filter

$$f_c = \frac{1}{2\pi RC}$$



$$\tau = RC$$

The magnitude response is:

$$\left|H(f)\right| = \frac{1}{\sqrt{1 + (f/f_c)^2}}$$

The attenuation at a frequency $f$ well above $f_c$ is about 20 dB per decade.

**Example**

To attenuate 60 Hz interference by a factor of 10 (20 dB) with a first-order filter:

$$\frac{1}{\sqrt{1+(60/f_c)^2}} = 0.1 \Rightarrow \frac{60}{f_c} \approx 9.95 \Rightarrow f_c \approx 6.0\ \text{Hz}$$

The time constant is $\tau = 1/(2\pi \times 6.0) \approx 26.4$ ms, and the signal settles to about 99 percent after roughly $5\tau \approx 132$ ms. A first-order filter therefore buys 60 Hz rejection at the cost of a slow response, so a notch or a higher-order filter is often more suitable when both rejection and speed matter.

##### Higher-Order Filters

Second-order and higher filters give steeper roll-off (40 dB per decade for second order) but add complexity and phase shift. Common alloys of response shape include:

| Filter response | Characteristic |
| --- | --- |
| Butterworth | Flat passband, moderate roll-off |
| Bessel | Best step response and linear phase, gentle roll-off |
| Chebyshev | Steeper roll-off, ripple in passband |
| Notch | Deep rejection at a single frequency (for example 50 Hz or 60 Hz) |

##### Balanced (Differential) Filtering

Filter components in a two-wire signal path must be matched in both conductors, otherwise a common-mode disturbance is converted into a differential error. A differential filter often uses two equal series resistors and a capacitor across the pair, with optional smaller capacitors from each line to ground (common-mode capacitors).

[Inference] Capacitors from each line to ground are effective at high frequencies, but mismatched values or tolerances convert common-mode noise into differential noise. Use closely matched, low-tolerance components, and keep the common-mode capacitors smaller than the differential capacitor.

##### Source Impedance and Filter Loading

The resistance used in an input filter adds to the source impedance. For a voltage input, the filter resistor and the input impedance of the module form a divider, and the module's bias currents produce an offset across the resistor.

$$V_{offset} = I_{bias} \times R_{filter}$$

For a current loop, a series resistor reduces the available compliance voltage (a smaller concern), while a shunt capacitor across the module's sense resistor creates the filter.

##### Transient and Surge Components

Surge protection (varistors, TVS diodes, gas discharge tubes) addresses large transients rather than continuous noise, and is a separate layer. A series resistor, shunt TVS, and shunt capacitor form a simple protection and filtering stage that also limits the energy reaching the input.

#### Anti-Aliasing

Before sampling, any component above half the sampling frequency must be attenuated, because it would otherwise fold into the measured band as a false low-frequency signal.

$$f_s > 2 f_{max}$$



$$f_{alias} = \left| f_{in} - k f_s \right|$$

**Example**

A module that samples each channel at 100 Hz receives 140 Hz noise:

$$f_{alias} = |140 - 1\times 100| = 40\ \text{Hz}$$

The 140 Hz noise appears as a 40 Hz fluctuation that no digital filter can distinguish from a real signal. Only an analog filter ahead of the converter, or a converter that oversamples at a much higher internal rate, can prevent this.

Sigma-delta converters oversample the input at a high internal rate, which makes the analog anti-aliasing requirement much easier, and then apply a digital filter that reduces the data rate. [Inference: this is the common architecture in temperature and precision modules, but details vary.]

#### Module Digital Filters

PLC analog modules offer configurable digital filtering, often described as filter frequency, integration time, or update rate.

| Filter type | Behavior |
| --- | --- |
| 50/60 Hz notch (rejection) filter | Places nulls at the line frequency and its harmonics; the conversion time is an integer multiple of the line period |
| Sinc (comb) filter | Nulls at multiples of the output data rate; longer filters give deeper nulls |
| Moving average | Averages a number of consecutive samples |
| Fast or no filter | Short response time, little noise rejection |

A common technique for line rejection: set the integration window to an integer number of line cycles, so that a sinusoidal disturbance at the line frequency averages to zero over the window.

$$T_{int} = \frac{n}{f_{line}}$$

**Example**

With $f_{line} = 60$ Hz and $n = 1$: $T_{int} = 16.67$ ms. With $n = 3$: $T_{int} = 50$ ms. A 50 Hz installation uses 20 ms per cycle. A 50/60 Hz combined setting uses a window that is an integer multiple of both periods (for example 100 ms) [Inference: some modules use an equivalent approach with different timing].

The trade-off is direct: a longer integration window gives better rejection and higher effective resolution but a slower update rate. [Unverified] Available filter choices and timing vary by manufacturer and module family.

#### Software Filters in the PLC Program

Program filters supplement hardware filters. They should be applied only when the hardware filtering is insufficient, since they add delay and depend on scan or task timing.

##### Moving Average

An $N$-sample moving average reduces uncorrelated noise by $\sqrt{N}$:

$$\sigma_{avg} = \frac{\sigma}{\sqrt{N}}$$

The delay is approximately $\frac{N-1}{2}$ samples.

##### Exponential (First-Order) Filter

$$y_k = y_{k-1} + \alpha\left(x_k - y_{k-1}\right), \qquad \alpha = \frac{T_s}{\tau + T_s}$$

where $T_s$ is the execution period and $\tau$ is the desired time constant.

##### Median Filter

A median of several samples rejects isolated spikes without smearing step changes, which makes it suitable for impulsive noise from switching events.

##### Deadband (Hysteresis) Filter

The output updates only when the input differs from the held output by more than a set deadband. This stops small noise fluctuations from propagating but introduces a quantization-like effect of the deadband size.

##### Structured Text Examples

**Exponential filter with a fixed execution period**

```iecst
FUNCTION_BLOCK FB_ExpFilter
VAR_INPUT
    In    : REAL;
    Ts    : REAL := 0.010;    // execution period, seconds
    Tau   : REAL := 0.200;    // filter time constant, seconds
END_VAR
VAR_OUTPUT
    Out   : REAL;
END_VAR
VAR
    alpha : REAL;
    init  : BOOL := FALSE;
END_VAR

IF NOT init THEN
    Out  := In;
    init := TRUE;
END_IF;

alpha := Ts / (Tau + Ts);
Out   := Out + alpha * (In - Out);
END_FUNCTION_BLOCK
```

Call this block from a cyclic task whose period equals `Ts`. If it runs in the main scan with a variable scan time, the effective time constant varies with the scan time.

**Median-of-five filter for spike rejection**

```iecst
FUNCTION_BLOCK FB_Median5
VAR_INPUT
    In  : REAL;
END_VAR
VAR_OUTPUT
    Out : REAL;
END_VAR
VAR
    buf  : ARRAY[0..4] OF REAL;
    sort : ARRAY[0..4] OF REAL;
    idx  : INT := 0;
    i, j : INT;
    tmp  : REAL;
    init : BOOL := FALSE;
END_VAR

IF NOT init THEN
    FOR i := 0 TO 4 DO
        buf[i] := In;
    END_FOR;
    init := TRUE;
END_IF;

buf[idx] := In;
idx := (idx + 1) MOD 5;

FOR i := 0 TO 4 DO
    sort[i] := buf[i];
END_FOR;

FOR i := 0 TO 3 DO
    FOR j := 0 TO 3 - i DO
        IF sort[j] > sort[j + 1] THEN
            tmp := sort[j];
            sort[j] := sort[j + 1];
            sort[j + 1] := tmp;
        END_IF;
    END_FOR;
END_FOR;

Out := sort[2];
END_FUNCTION_BLOCK
```

**Deadband filter**

```iecst
FUNCTION_BLOCK FB_DeadbandFilter
VAR_INPUT
    In       : REAL;
    Deadband : REAL := 0.05;   // engineering units
END_VAR
VAR_OUTPUT
    Out : REAL;
END_VAR
VAR
    init : BOOL := FALSE;
END_VAR

IF NOT init THEN
    Out  := In;
    init := TRUE;
ELSIF ABS(In - Out) > Deadband THEN
    Out := In;
END_IF;
END_FUNCTION_BLOCK
```

**Output (illustrative behavior of the three filters on a noisy 50.0 signal with one spike)**

| Sample | Raw input | Exponential filter (alpha = 0.2) | Median of 5 | Deadband 0.1 |
| --- | --- | --- | --- | --- |
| 1 | 50.0 | 50.00 | 50.0 | 50.0 |
| 2 | 50.1 | 50.02 | 50.0 | 50.0 |
| 3 | 49.9 | 50.00 | 50.0 | 50.0 |
| 4 | 58.0 | 51.60 | 50.0 | 58.0 |
| 5 | 50.0 | 51.28 | 50.0 | 50.0 |
| 6 | 50.1 | 51.04 | 50.1 | 50.0 |

The exponential filter smears the spike over several samples, the median filter removes it, and the deadband filter passes it because it exceeds the band. The best choice depends on the noise type.

#### Cascading Filters and Total Delay

When filters are cascaded at several layers, delays and settling times add. For first-order stages, the time constants add approximately for a rough estimate:

$$\tau_{total} \approx \sum_i \tau_i$$

A more accurate treatment combines the transfer functions, but for design review the sum of the individual delays is a conservative guide. For a control loop, ensure that total filter delay is small relative to the process time constant, a common guideline being less than about one tenth of the dominant process time constant [Inference: guideline depends on the process and control objective].

**Example**

A temperature loop has a process time constant of 60 s. The analog filter contributes 0.05 s, the module filter 0.2 s, and the program filter 2 s. The total of about 2.25 s is below 6 s (one tenth of 60 s), so the filtering delay is acceptable. The same program filter on a 3 s pressure loop would be excessive.

#### Filter Trade-Offs

| Choice | Benefit | Cost |
| --- | --- | --- |
| Lower cutoff frequency | More noise rejection | Slower response, more phase lag |
| Longer averaging window | Smoother value, higher effective resolution | Delay, slower alarms |
| Notch filter | Strong line-frequency rejection | Update rate tied to line period |
| Median filter | Removes spikes without smearing steps | Needs several samples, small delay |
| Deadband | Quiet display and stable outputs | Reduces sensitivity to small real changes |

### Diagnosing Noise Problems

#### Identify the Noise Character

| Observation | Likely source |
| --- | --- |
| Noise at exactly 50 or 60 Hz | Power-line pickup, ground loop |
| Noise at harmonics of line frequency | Rectifiers, nonlinear loads, lighting ballasts |
| Spikes coinciding with a contactor or drive starting | Switching transients, capacitive coupling |
| Fast jitter correlated with the VFD carrier frequency | Common-mode noise from the drive |
| Noise that appears only when a radio is keyed nearby | Radiated RFI |
| Offset that shifts with load changes elsewhere | Ground loop or common-impedance coupling |
| Slow wander over minutes | Temperature drift, thermal EMF, sensor drift |
| Noise only when the cable is touched or moved | Poor connection, damaged shield, microphonic effects |

#### Diagnostic Procedure

1. **Characterize the noise.** Trend the raw value at the highest available rate, or use an oscilloscope at the module terminals. Note the frequency, amplitude, and correlation with equipment operation.
2. **Test the module with a clean source.** Replace the field signal with a calibrator or a battery-powered source at the module terminals. If the noise disappears, the source is in the field wiring or sensor.
3. **Correlate with events.** Switch nearby equipment on and off and observe the effect.
4. **Check the shield.** With power off, verify shield continuity along the cable and verify that the shield is grounded only where intended. Look for unintended ground contacts at junction boxes, glands, and terminals.
5. **Check grounding.** Measure the AC and DC voltage between the field ground and the panel ground. A significant AC voltage indicates a ground potential difference.
6. **Check routing.** Look for parallel runs with power cables and for crossings.
7. **Check terminations.** Retighten terminals, inspect for corrosion, and ensure the drain wire is short.
8. **Apply remedies in order.** Fix routing and shield termination first, then add isolation, then adjust the module filter, and last add a program filter.

[Inference] An oscilloscope grounded to earth can itself introduce a ground loop into the measurement. A battery-powered or isolated oscilloscope, and differential probes, give a more reliable picture.

### Installation Checklist

- Use shielded twisted-pair cable for every analog signal; use individually shielded pairs in multipair cables.
- Keep analog cables physically separated from power, motor, and VFD cables; cross them at 90 degrees.
- Terminate shields per the chosen strategy, with short connections or 360-degree clamps.
- Insulate the unterminated shield end when using one-end termination.
- Maintain shield continuity through junction boxes and terminal strips.
- Provide a low-impedance, single-point functional earth for shield and analog common.
- Install equipotential bonding along long runs if both-end termination is used.
- Choose differential or isolated inputs where ground potential differences or high common-mode noise are expected.
- Fit surge protection on outdoor and long cable runs, and account for added series resistance.
- Select the module filter frequency to match the line frequency, or both for 50/60 Hz mixed installations.
- Disable unused channels to improve update rate where the module is multiplexed.
- Verify the final installation by measurement, with the plant operating in its noisiest normal condition.

### Graphical Summary

The following illustration contrasts shield termination at one end, both ends, and hybrid, showing where loop current can flow.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img">
<title>Shield Termination Strategies (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">Shield Termination Strategies (svg_diagram)</text>

<text x="140" y="58" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">One end</text>

<rect x="20" y="90" width="60" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="50" y="120" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Sensor</text>

<rect x="200" y="90" width="60" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="230" y="120" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">PLC</text>

<line x1="80" y1="105" x2="200" y2="105" stroke="`#d9480f`" stroke-width="2" />

<line x1="80" y1="125" x2="200" y2="125" stroke="`#d9480f`" stroke-width="2" />

<rect x="80" y="85" width="120" height="60" fill="none" stroke="`#1971c2`" stroke-width="1.5" stroke-dasharray="6,3" />

<line x1="200" y1="85" x2="200" y2="190" stroke="`#1971c2`" stroke-width="1.5" />

<line x1="180" y1="190" x2="220" y2="190" stroke="currentColor" stroke-width="1.5" />

<line x1="186" y1="198" x2="214" y2="198" stroke="currentColor" stroke-width="1.5" />

<line x1="192" y1="206" x2="208" y2="206" stroke="currentColor" stroke-width="1.5" />

<text x="140" y="240" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">No low-frequency loop current</text>

<text x="140" y="256" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Open end is less effective at RF</text>

<text x="400" y="58" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Both ends</text>

<rect x="280" y="90" width="60" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="310" y="120" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Sensor</text>

<rect x="460" y="90" width="60" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="490" y="120" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">PLC</text>

<line x1="340" y1="105" x2="460" y2="105" stroke="`#d9480f`" stroke-width="2" />

<line x1="340" y1="125" x2="460" y2="125" stroke="`#d9480f`" stroke-width="2" />

<rect x="340" y="85" width="120" height="60" fill="none" stroke="`#1971c2`" stroke-width="1.5" stroke-dasharray="6,3" />

<line x1="340" y1="85" x2="340" y2="190" stroke="`#1971c2`" stroke-width="1.5" />

<line x1="460" y1="85" x2="460" y2="190" stroke="`#1971c2`" stroke-width="1.5" />

<line x1="320" y1="190" x2="360" y2="190" stroke="currentColor" stroke-width="1.5" />

<line x1="326" y1="198" x2="354" y2="198" stroke="currentColor" stroke-width="1.5" />

<line x1="332" y1="206" x2="348" y2="206" stroke="currentColor" stroke-width="1.5" />

<line x1="440" y1="190" x2="480" y2="190" stroke="currentColor" stroke-width="1.5" />

<line x1="446" y1="198" x2="474" y2="198" stroke="currentColor" stroke-width="1.5" />

<line x1="452" y1="206" x2="468" y2="206" stroke="currentColor" stroke-width="1.5" />

<line x1="340" y1="170" x2="460" y2="170" stroke="`#c92a2a`" stroke-width="1.5" stroke-dasharray="5,4" />

<text x="400" y="240" text-anchor="middle" font-size="10" font-family="sans-serif" fill="`#c92a2a`">Possible ground loop current in shield</text>

<text x="400" y="256" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Best RF shielding; needs equipotential bonding</text>

<text x="660" y="58" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Hybrid</text>

<rect x="540" y="90" width="60" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="570" y="120" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Sensor</text>

<rect x="720" y="90" width="60" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="750" y="120" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">PLC</text>

<line x1="600" y1="105" x2="720" y2="105" stroke="`#d9480f`" stroke-width="2" />

<line x1="600" y1="125" x2="720" y2="125" stroke="`#d9480f`" stroke-width="2" />

<rect x="600" y="85" width="120" height="60" fill="none" stroke="`#1971c2`" stroke-width="1.5" stroke-dasharray="6,3" />

<line x1="600" y1="85" x2="600" y2="160" stroke="`#1971c2`" stroke-width="1.5" />

<line x1="580" y1="190" x2="620" y2="190" stroke="currentColor" stroke-width="1.5" />

<line x1="586" y1="198" x2="614" y2="198" stroke="currentColor" stroke-width="1.5" />

<line x1="592" y1="206" x2="608" y2="206" stroke="currentColor" stroke-width="1.5" />

<line x1="600" y1="160" x2="600" y2="190" stroke="`#1971c2`" stroke-width="1.5" />

<line x1="720" y1="85" x2="720" y2="165" stroke="`#1971c2`" stroke-width="1.5" />

<line x1="710" y1="165" x2="730" y2="165" stroke="currentColor" stroke-width="2" />

<line x1="710" y1="173" x2="730" y2="173" stroke="currentColor" stroke-width="2" />

<line x1="720" y1="173" x2="720" y2="190" stroke="`#1971c2`" stroke-width="1.5" />

<line x1="700" y1="190" x2="740" y2="190" stroke="currentColor" stroke-width="1.5" />

<line x1="706" y1="198" x2="734" y2="198" stroke="currentColor" stroke-width="1.5" />

<line x1="712" y1="206" x2="728" y2="206" stroke="currentColor" stroke-width="1.5" />

<text x="660" y="240" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Capacitor blocks LF loop current</text>

<text x="660" y="256" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Capacitor passes RF like a direct ground</text>

<text x="400" y="330" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Orange: signal conductors | Blue dashed: cable shield | Red dashed: loop current path</text>

<text x="400" y="350" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">The preferred strategy depends on cable length, noise frequency, and the ground potential difference</text>

</svg>

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| 50/60 Hz ripple on the reading | Capacitive or inductive pickup, ground loop, shield both ends at different potentials | Verify shielded twisted pair, check shield termination, set the module notch filter to the line frequency |
| Noise appears only when a VFD runs | High-frequency common-mode noise, poor separation | Use shielded VFD cable, increase separation, use 360-degree shield termination, add VFD output filters, consider isolated inputs |
| Noise gets worse after the shield is connected | Shield connected at both ends with a ground potential difference, or shield connected to a noisy ground | Disconnect one end, or use hybrid termination or an equipotential conductor |
| Noise gets worse after the shield is disconnected | Shield was diverting capacitive noise | Reconnect at the designated end; verify correct termination |
| Random spikes in the reading | Switching transients, loose connection | Median filter as a stopgap; fix the source (suppress coils) and check terminations |
| Radio keyed nearby disturbs readings | Radiated RFI demodulated in the input stage | Add input capacitors or ferrites, use 360-degree shield termination, enclosed metal cabinet |
| Reading varies when other loads switch | Common-impedance coupling in shared returns | Separate returns, star grounding, use isolated or differential inputs |
| Reading is stable but slow to respond | Excessive filtering across layers | Review module filter, hardware RC, and program filter; reduce the total delay |
| False low-frequency fluctuation not matched to any source | Aliasing of higher-frequency noise | Add analog anti-aliasing filtering, choose a converter or filter setting with higher oversampling |
| Reading fluctuates only when the cable is handled | Broken shield or conductor, loose terminal | Inspect and re-terminate; replace damaged cable |
| Offset that changes with machine state | Ground loop through shield or signal common | Isolate the signal, correct grounding and bonding |

### Common Pitfalls

- **Grounding the shield at both ends by default** without checking for ground potential differences.
- **Leaving the shield floating at both ends**, which provides no protection and may worsen capacitive coupling.
- **Using long drain-wire pigtails** at high-frequency noise levels, which defeats the shield.
- **Breaking shield continuity at junction boxes** or grounding it at an intermediate point inadvertently.
- **Mixing analog signals with power or digital signals** in the same cable or tray.
- **Using the shield as a signal return or power conductor.**
- **Relying on software filtering** to fix a grounding, routing, or shield problem.
- **Stacking filters** at several layers without accounting for the combined delay.
- **Unbalanced filter components** that convert common-mode noise into differential error.
- **Ignoring aliasing**, then treating a false low-frequency component as a real process variation.
- **Setting the module filter to the wrong line frequency**, which leaves 50 or 60 Hz interference unrejected.
- **Assuming the oscilloscope shows the real signal** when its own ground connection is altering the circuit.
- **Compromising safety grounding** for noise reasons; protective earth must always be maintained as required by code.
- **Applying an averaging filter in a variable scan time**, giving an unpredictable effective time constant.

**Conclusion**

Reliable analog measurement depends on controlling noise in layers. Understanding the coupling mechanisms (conductive, capacitive, inductive, and radiated) tells the installer which remedy applies. Cable selection and routing, with twisted pairs, appropriate shielding, and separation from power wiring, prevents most noise from reaching the signal. Shield termination converts a shield from a passive conductor into an effective screen: one-end termination blocks low-frequency ground loop current, both-end termination gives the best high-frequency shielding where equipotential bonding exists, and hybrid termination provides both behaviors, and in every case short, low-impedance connections matter. Differential or isolated inputs reject common-mode disturbances within their rated limits. Filtering, applied in analog hardware, module firmware, and the PLC program, removes residual noise but always costs response time and must be matched to the loop dynamics and to the sampling rate to avoid aliasing. A methodical diagnosis that characterizes the noise, isolates the source, and applies remedies in order of effectiveness produces stable measurements without unnecessary filtering.

**Related Topics**

- Signal isolation and conditioning, galvanic isolators, and loop isolators
- Single-ended, pseudo-differential, and differential analog inputs
- Common-mode rejection ratio and instrumentation amplifier input stages
- Grounding systems: protective earth, functional earth, and equipotential bonding
- Electromagnetic compatibility (EMC) standards and immunity testing for industrial equipment
- Variable frequency drive installation practices, output filters, and shielded motor cable
- Surge protective devices and lightning protection for instrumentation
- Resolution, accuracy, and sampling rate of analog modules
- Anti-aliasing, oversampling, and digital filter design (sinc, FIR, IIR)
- Thermocouple and RTD input modules and low-level signal wiring
- Cable tray segregation, conduit, and cable category separation standards