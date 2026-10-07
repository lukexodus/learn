## Signal Conditioning, Filtering, and Noise Management


Signal conditioning, filtering, and noise management cover everything that happens between the raw transducer output of a tool-mounted force/torque (F/T) sensor and the clean wrench signal consumed by a force controller, a contact detector, or a process monitor. The transducer produces microvolt-to-millivolt signals (strain gauge bridges) or femtofarad-scale changes (capacitive elements) in an electrically hostile environment: servo drives, welding equipment, spindles, and long cable runs on a moving robot arm. Conditioning amplifies and cleans this signal, filtering trades noise against bandwidth and delay, and noise management addresses grounding, shielding, and mechanical sources of disturbance so that the measurement is both accurate and usable in a control loop.

### Purpose and Context

The quality of a force measurement is set by its **signal-to-noise ratio (SNR)** and its **usable bandwidth**. Every design decision in the chain affects one or both:

- Gain and excitation set the signal level relative to the noise of the electronics
- Filter cutoffs set how much noise is removed and how much phase lag is added
- Grounding, shielding, and cable routing set how much external interference enters
- Sampling rate and ADC resolution set the quantization floor and aliasing risk
- Mechanical isolation and structural design set how much vibration reaches the sensor

**Key Points**

- Noise is best rejected **early and close to the sensor**, before it is amplified or digitized. Digitizing at the sensor and transmitting over a digital bus removes the most vulnerable analog cable segment.
- Filtering always trades **noise reduction against delay**. In a force control loop, the delay reduces stability margin, so filter design is a control design decision, not only a signal decision.
- Aliasing cannot be fixed after sampling. An **analog anti-aliasing filter** before the ADC (or oversampling with digital decimation) is required.
- Many apparent "sensor noise" problems are actually **mechanical** (vibration, cable tension, thermal gradients) or **compensation** errors (gravity, inertial loads) rather than electronic noise.

### Signal Chain Overview

```mermaid
flowchart LR
    A[Transducer: bridge, capacitive plates, optical element] --> B[Excitation and Preamplification]
    B --> C[Analog Anti-Aliasing Filter]
    C --> D[ADC: sampling and quantization]
    D --> E[Digital Filtering and Decimation]
    E --> F[Calibration Matrix and Compensation]
    F --> G[Wrench Output over Bus]
    G --> H[Controller: additional filtering, thresholds, control law]
    N1[Electrical interference: EMI, ground loops] -. "couples in" .-> A
    N1 -. "couples in" .-> B
    N2[Mechanical disturbance: vibration, cable force, thermal] -. "acts on" .-> A
    N3[Quantization and aliasing] -. "introduced at" .-> D
```

### Noise Sources and Characterization

#### Electronic Noise

| Source | Character | Notes |
| --- | --- | --- |
| Thermal (Johnson) noise | White, set by resistance and temperature | Bridge resistance sets a floor |
| Amplifier input voltage and current noise | White plus low-frequency 1/f component | Choose low-noise instrumentation amplifiers |
| Flicker (1/f) noise | Dominates at low frequency | Reduced by carrier (AC) excitation with synchronous demodulation |
| Reference and excitation noise | Multiplicative, scales with signal | Ratiometric measurement cancels it |
| Quantization noise | Uniform, set by ADC resolution | Reduced by oversampling |
| Power supply noise and ripple | Narrowband or switching frequencies | Rejected by supply filtering and high PSRR |

Thermal noise voltage density for a resistance $R$ at temperature $T$:

$$e_n = \sqrt{4 k_B T R}$$

where $k_B$ is Boltzmann's constant. The RMS noise over a bandwidth $B$ is:

$$V_{n,rms} = \sqrt{4 k_B T R B}$$

Noise scales with the square root of bandwidth, so halving the measurement bandwidth reduces white noise by about 29 percent.

#### External Interference

| Coupling Path | Mechanism | Typical Sources | Mitigation |
| --- | --- | --- | --- |
| Capacitive (electric field) | Displacement current into high-impedance nodes | Switching converters, PWM drive lines | Shielding, guarding, shorter analog lengths |
| Inductive (magnetic field) | Induced voltage in loops | Motor cables, transformers, welding current | Twisted pairs, small loop area, separation |
| Conductive (common impedance) | Shared ground or supply impedance | Ground loops, shared return paths | Single-point grounding, isolation |
| Radiated (RF) | Antenna-like pickup | Arc welding, radio transmitters, VFDs | Shielded enclosures, ferrites, filtering |

#### Mechanical and Environmental Noise

- **Structural vibration** from spindles, grinders, and robot servo resonances appears as real load on the sensor and cannot be removed electrically without also removing real signal
- **Cable and hose motion** changes forces on the tool side of the sensor and appears as slow, pose-dependent drift or bursts
- **Thermal gradients** create apparent strain and offset drift
- **Air currents and acoustic pressure** can matter for very sensitive, low-range sensors [Inference: significance depends on sensor range and enclosure]
- **Robot servo ripple and gear meshing** produce periodic disturbances at frequencies tied to joint speed

#### Quantifying Noise

Key metrics:

- **RMS noise** per axis over a defined bandwidth, measured with the sensor unloaded and stationary
- **Peak-to-peak noise**, often approximated as 6 to 6.6 times RMS for Gaussian noise [Inference: assumes approximately Gaussian, stationary noise]
- **Noise density** (units per $\sqrt{\text{Hz}}$), which allows scaling to any bandwidth
- **Signal-to-noise ratio**:

$$\text{SNR}_{dB} = 20\log_{10}\left(\frac{V_{signal,rms}}{V_{noise,rms}}\right)$$

- **Effective resolution**, commonly taken as a multiple of RMS noise, such as the peak-to-peak value:

$$\Delta F_{res} \approx 6.6\,\sigma_F$$

where $\sigma_F$ is the RMS force noise, so a lower bandwidth directly improves the smallest resolvable force.

**Example: Scaling Noise With Bandwidth**

A sensor specifies force noise density of $0.02\ \text{N}/\sqrt{\text{Hz}}$ (assumed, white).

- At 100 Hz bandwidth: $\sigma_F = 0.02\times\sqrt{100} = 0.2$ N RMS
- At 25 Hz bandwidth: $\sigma_F = 0.02\times\sqrt{25} = 0.1$ N RMS

**Output:** Reducing bandwidth from 100 Hz to 25 Hz halves the RMS noise, and the effective resolution improves from about 1.3 N to about 0.66 N peak-to-peak. If the process needs ±0.5 N regulation, the bandwidth must be reduced further or a lower-noise sensor selected.

### Analog Signal Conditioning

#### Excitation

- **DC excitation** is simple and adequate for many sensors, but it is exposed to thermoelectric offsets and 1/f noise.
- **AC (carrier) excitation** modulates the signal to a higher frequency, away from 1/f noise and DC drift, and recovers it by synchronous demodulation. It also rejects interference that is not at the carrier frequency.
- **Ratiometric measurement**: using the excitation voltage as the ADC reference makes the digital output proportional to $V_{out}/V_{ex}$, which cancels excitation drift and noise.

#### Amplification

For a strain gauge full bridge with sensitivity $S_b$ (mV/V), excitation $V_{ex}$, and full-scale load, the required gain sets the signal to use most of the ADC range:

$$G \approx \frac{V_{ADC,FS}}{S_b\,V_{ex}\,(F/F_{FS})}$$

Instrumentation amplifier requirements:

- High **common-mode rejection ratio (CMRR)**, since bridge outputs ride on a common-mode voltage of half the excitation
- Low **input offset voltage and drift**, because the signal is small
- Low **input noise** density
- Adequate **bandwidth** at the chosen gain, since gain-bandwidth product limits speed

Common-mode rejection converts a common-mode interference $V_{cm}$ into a differential error:

$$V_{err} = \frac{V_{cm}}{\text{CMRR}}$$

A CMRR of 100 dB (a factor of $10^5$) reduces 1 V of common-mode interference to 10 µV, which is a significant fraction of a bridge signal of a few millivolts.

**Example: Gain Selection**

A full-bridge sensor has sensitivity 2 mV/V with $V_{ex} = 5$ V, so full-scale output is 10 mV. The ADC input range is ±2.5 V.

$$G \approx \frac{2.5}{0.010} = 250$$

**Output:** A gain of about 250 uses the full ADC range at rated load. In practice, choose a somewhat lower gain (for example 200) to leave headroom for overload and offset, and remember that the amplifier's bandwidth at gain 200 to 250 must exceed the desired signal bandwidth.

#### Offset Trim and Bridge Balance

Initial bridge imbalance and tool weight offsets can consume ADC range at high gain. Options: hardware offset trim, a programmable offset DAC, or a wider ADC range with high resolution and software bias subtraction.

#### Lead-Wire and Cable Effects

- Remote bridges use **4-wire (Kelvin) or 6-wire connections** so that excitation lead resistance does not change the applied bridge voltage.
- Cable capacitance and resistance form a low-pass filter with the source impedance. High-impedance sources (capacitive sensors) are especially sensitive to cable capacitance, so their front-end electronics should sit next to the sensing element.
- Long analog cables act as antennas. Place the amplifier and ADC at the sensor and send data digitally.

#### Anti-Aliasing Filter

Any content above half the sampling rate folds back into the measurement band. The analog filter must attenuate content above the Nyquist frequency $f_s/2$ to below the noise floor or the LSB level before sampling. A simple RC low-pass:

$$f_c = \frac{1}{2\pi R C}$$

with attenuation of about $20\ \text{dB/decade}$ per pole. **Oversampling** relaxes the requirement: sampling at a rate much higher than the signal bandwidth moves the Nyquist frequency far above the band of interest, so a simple low-order analog filter suffices, and a sharper digital filter then decimates to the output rate.

### Analog-to-Digital Conversion

#### Resolution and Quantization

For an ADC with $N$ bits and full-scale range $V_{FS}$, the least significant bit is:

$$\text{LSB} = \frac{V_{FS}}{2^N}$$

and the ideal quantization noise (RMS) is:

$$\sigma_q = \frac{\text{LSB}}{\sqrt{12}}$$

The ideal SNR for a full-scale sine wave is approximately:

$$\text{SNR}_{ideal} \approx 6.02\,N + 1.76\ \text{dB}$$

Real converters achieve fewer **effective number of bits (ENOB)** because of thermal noise, reference noise, and nonlinearity.

#### Oversampling and Decimation

Sampling at $f_s = M\,f_{out}$ and averaging or digitally filtering $M$ samples reduces white noise (including quantization noise) by approximately $\sqrt{M}$:

$$\sigma_{avg} = \frac{\sigma}{\sqrt{M}}$$

This gives roughly one additional effective bit for every factor of four in oversampling ratio, provided the noise is white and uncorrelated with the signal [Inference: real gain depends on noise spectrum and ADC linearity].

**Sigma-delta ADCs** implement heavy oversampling internally with noise shaping and digital filtering, and are widely used in precision F/T front ends. Their digital filters have inherent group delay, which must be accounted for in the control loop.

**Example: Oversampling Benefit**

A 16-bit ADC has ENOB of 14 bits at 1 kHz output rate. Oversample by $M = 16$ to an output of 1 kHz (internal rate 16 kHz).

- Noise reduction: $\sqrt{16} = 4$, or about 2 additional bits
- Effective resolution: about 16 bits in the ideal white-noise case

**Output:** Oversampling recovers up to the converter's nominal resolution for white noise. Actual gain depends on the converter and should be confirmed against noise measurements.

#### Sampling Rate Selection

- Sample at a rate at least several times the highest frequency of interest. The Nyquist minimum of $2f_{max}$ is a theoretical limit, not a design target.
- For force control loops, the sensor update rate should be substantially higher than the control loop bandwidth, and the data should arrive at the controller at a fixed, known latency [Inference: a ratio of 10 or more between sample rate and loop bandwidth is a common rule of thumb].
- Synchronize sensor sampling to the controller cycle where possible, to avoid jitter and beat effects.

### Digital Filtering

#### Filter Families

| Filter | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Moving average (FIR boxcar) | Mean of the last $N$ samples | Simple, linear phase, good white-noise reduction | Poor stopband attenuation, delay of $(N-1)/2$ samples |
| First-order IIR (exponential) | Weighted average with exponential memory | Very cheap, minimal state | Slow rolloff (20 dB/decade), phase lag |
| Butterworth (IIR) | Maximally flat passband | Good general-purpose choice | Nonlinear phase, delay varies with frequency |
| Bessel (IIR) | Maximally flat group delay | Preserves waveform shape, useful for transients | Gentle rolloff |
| Chebyshev / elliptic | Sharper transition with ripple | Aggressive rejection | Ripple, more phase distortion |
| Linear-phase FIR | Designed by windowing or optimization | Constant group delay, no phase distortion | More taps, larger fixed delay |
| Notch filter | Removes a narrow band | Removes spindle, mains, or resonance tones | Adds phase effects near the notch |
| Median filter | Nonlinear, order statistic | Removes spikes and outliers without smearing steps | Nonlinear, can distort fine signals |
| Kalman / model-based estimator | Uses a dynamic model of the signal | Optimal under model assumptions, can fuse sensors | Needs models and tuning |

#### First-Order Low-Pass

$$y_k = \alpha\,x_k + (1-\alpha)\,y_{k-1}, \qquad \alpha = \frac{\Delta t}{\tau + \Delta t}, \qquad \tau = \frac{1}{2\pi f_c}$$

Here $\Delta t$ is the sample period and $f_c$ is the cutoff frequency. Steady-state group delay at low frequency is approximately $\tau$.

#### Moving Average Properties

For an $N$-point moving average at sample rate $f_s$:

$$y_k = \frac{1}{N}\sum_{i=0}^{N-1}x_{k-i}$$

Delay (linear phase) is $\tau_d = \frac{N-1}{2 f_s}$. The frequency response has nulls at multiples of $f_s/N$, so a moving average is well suited to rejecting a known periodic disturbance by setting $N$ so that one window equals an integer number of disturbance periods.

**Example: Placing Moving-Average Nulls on a Disturbance**

A spindle produces a 120 Hz disturbance. Sample rate is 2400 Hz.

- Choose $N = f_s/f_{dist} = 2400/120 = 20$ so that the first null of the moving average sits at 120 Hz
- Delay: $(20-1)/(2\times2400) \approx 3.96$ ms

**Output:** A 20-point moving average removes the 120 Hz tone (and its harmonics at multiples of 120 Hz) at the cost of about 4 ms delay. If 4 ms is too much for the control loop, use a notch filter with less delay, or reduce the disturbance at the source.

#### Notch Filter

A second-order digital notch centered at $f_0$ with quality factor $Q$ has transfer function (in the $z$ domain, using the bilinear transform):

$$H(z) = \frac{1 - 2\cos\omega_0\,z^{-1} + z^{-2}}{1 - 2r\cos\omega_0\,z^{-1} + r^2 z^{-2}}\cdot g$$

where $\omega_0 = 2\pi f_0/f_s$, $r<1$ sets the notch width (closer to 1 gives a narrower notch), and $g$ normalizes the passband gain. Narrow notches remove disturbances precisely but are sensitive to drift in the disturbance frequency, which occurs when spindle speed varies. For variable-speed processes, adapt the notch frequency to the measured speed.

#### Median and Outlier Rejection

Spikes from EMI bursts or connector glitches can be removed with a short median filter (for example 3 to 5 samples) or a rate-limit check that rejects samples that change faster than physically possible. Apply these before linear filters, since a linear filter smears a spike into a long tail.

#### Filtering Placement

| Location | Advantages | Considerations |
| --- | --- | --- |
| In the sensor electronics | Uses raw, high-rate data, reduces bus load | Fixed by manufacturer settings or configurable |
| In the fieldbus device or interface box | Deterministic, offloads the controller | Delay must be characterized |
| In the robot controller | Flexible, can differ per task | Works on already-decimated data, aliasing may already be present |
| Task-specific (per control loop) | Tuned to the specific control bandwidth | Adds delay only where needed |

Avoid **cascading redundant filters** unintentionally. Filters in the sensor, the interface, and the controller multiply their delays and can double-attenuate the signal band.

### Filter Design for Force Control

#### Delay and Stability

A low-pass filter introduces phase lag. For a first-order filter with cutoff $f_c$, the phase lag at frequency $f$ is:

$$\phi(f) = -\arctan\left(\frac{f}{f_c}\right)$$

Force control loops that close on a stiff environment have little phase margin to spare, and added filter lag can produce oscillation or chatter. Guidance:

- Place the filter cutoff **well above the force loop crossover frequency**, not just above the frequency of the motion of interest [Inference: a factor of 3 to 5 is a common starting point, tuned by test]
- Prefer **low-delay** filters (low-order IIR, Bessel) in the loop, and keep heavier filtering for monitoring and logging paths that do not close a loop
- Use **separate filtered and unfiltered channels**: the control loop uses the lightly filtered signal, and process monitoring uses a heavily filtered copy
- Account for **total loop delay**, including sensor conversion, bus transport, and controller sample-and-hold

Total effective delay in the loop is the sum of components:

$$T_{delay} = T_{ADC} + T_{filter} + T_{bus} + T_{ctrl}$$

**Example: Filter Cutoff for a Force Loop**

A force control loop has an estimated crossover frequency of 15 Hz. Sensor data arrives at 1 kHz.

- Starting cutoff: $f_c \approx 4\times15 = 60$ Hz
- Time constant: $\tau = 1/(2\pi\times60) = 2.65$ ms
- Phase lag at crossover: $-\arctan(15/60) = -14^\circ$

**Output:** A 60 Hz first-order filter costs about 14 degrees of phase margin at the 15 Hz crossover, an acceptable trade for most designs. If measured noise at 60 Hz bandwidth exceeds the force tolerance, reduce noise at the source (mechanical isolation, shielding) before lowering the cutoff, since lowering it further eats stability margin.

#### Trade-off Summary

| Action | Noise Effect | Delay and Phase Effect | Risk |
| --- | --- | --- | --- |
| Lower cutoff | Less noise | More lag | Reduced loop stability |
| Higher cutoff | More noise | Less lag | Noise amplified by controller gains, actuator chatter |
| Higher-order filter | Steeper rolloff | More phase lag near cutoff | Ringing (some families), added delay |
| Notch at a known tone | Removes the tone | Local phase effect near the notch | Detuned if disturbance frequency drifts |
| Oversampling before decimation | Less noise with little added lag | Adds decimation filter delay | More processing |

### Derivative and Differentiation Noise

Control laws and detectors that use force rate $\dot{F}$ (contact detection by rate of change, derivative terms, impact detection) amplify high-frequency noise, since differentiation has gain proportional to frequency:

$$|H_{diff}(j\omega)| = \omega$$

Use a **filtered derivative** (differentiation combined with a low-pass) rather than a raw finite difference:

$$H_d(s) = \frac{s}{\tau_d s + 1}$$

where $\tau_d$ sets the bandwidth of the differentiation. Choose $\tau_d$ from the noise level and the fastest event to be detected.

### Grounding, Shielding, and Cabling

#### Grounding

- Use **single-point (star) grounding** for analog signals to avoid ground loops. A ground loop forms when two ground connections create a closed conductor loop that picks up magnetic fields and shared return currents.
- Keep **analog and digital returns separate** until a single point of connection, or use galvanic isolation (isolated digital interface, isolated supplies).
- Verify the **cable shield termination**: commonly terminate at one end (the receiving end or the sensor end as specified by the manufacturer) for low-frequency noise, and at both ends for RF shielding when ground loop currents are controlled. Follow the manufacturer's recommended practice [verify against manufacturer documentation].
- Bond the sensor housing and tool to a defined potential when there is a risk of process currents (welding) passing through the sensor structure.

#### Shielding and Cable Choice

- Use **twisted-pair, shielded cable** for analog signals, so that induced noise appears as common-mode and is rejected by the differential input
- Use **shielded, properly terminated cables** for digital fieldbus links, and use cables rated for continuous flexing on robot arms
- Separate signal cables from **power, motor, and welding cables**. Where they must cross, cross at right angles. Keep parallel runs separated by a distance appropriate to the power level
- Add **ferrite cores** to attenuate RF pick-up on cables where recommended
- Provide **strain relief** and service loops so that cable motion does not create triboelectric noise or intermittent contact

#### Welding and Drive Environments

Arc welding, plasma cutting, and variable-frequency drives produce broadband high-energy interference. Practical measures:

- Digitize at the sensor and use a robust, shielded digital link
- Insulate the tool from the robot flange where the process current path could pass through the sensor
- Use fiber-optic communication where the interference level is extreme
- Verify performance **with the process active**, not only in a quiet lab

### Digital Interfaces and Timing

| Interface | Characteristics | Considerations |
| --- | --- | --- |
| Analog voltage (±10 V, 0 to 5 V) | Simple, immediate | Susceptible to noise and ground loops, limited resolution at the controller ADC |
| Analog current (4 to 20 mA) | Better noise immunity than voltage | Less common for six-axis sensors |
| RS-422 / RS-485 serial | Differential, moderate speed | Protocol parsing and latency vary |
| CAN / CANopen | Robust, moderate data rate | Message timing and bus load |
| EtherCAT | Deterministic, low jitter, high rate | Needs a compatible master, good for synchronization |
| Ethernet (UDP/TCP or fieldbus-based) | High rate, flexible | Jitter depends on the network, use dedicated segments |
| USB | Convenient for setup and logging | Not deterministic, unsuited to real-time loops |

Timing considerations:

- **Latency** (age of data at the controller) and **jitter** (variation of latency) both degrade force control. A slightly slower but deterministic interface is generally better than a fast but jittery one
- **Time stamping** samples at the sensor supports synchronization with robot position data, which matters for quality monitoring and force-displacement signatures
- **Dropped or repeated samples** should be detected with sequence counters and mapped to a defined safe behavior

### Mechanical Noise Management

#### Vibration

- Identify vibration sources by spectrum analysis of the unloaded sensor signal while the process runs
- **Isolate** vibrating components (spindles, motors, vacuum pumps) from the sensor with mounts placed between the source and the sensor, keeping the sensor on the stiff side of the process path when the contact measurement must remain rigid
- Note that isolation placed **below** the sensor (between the sensor and contact) adds compliance and reduces the measurement bandwidth and stiffness
- Move the structural resonance of the tool-sensor stack **above** the control and filter bandwidths, or add damping so that excitation does not ring in the measurement:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k_{stack}}{m_{tool}}}$$

- Balance rotating tools to reduce once-per-revolution disturbances

#### Cable and Hose Forces

- Route with slack and anchor consistently so that pose-dependent tension is minimal and repeatable
- Do not let cables or hoses bridge across the sensor
- Identify residual cable effects with a contact-free orientation sweep, and remove them by re-routing, since compensation models do not capture cable stiffness well

#### Thermal Effects

- Allow warm-up before zeroing
- Insulate the sensor from hot tools
- Avoid drafts and radiant heat on one side of the sensor, which create gradients and offset drift

### Handling Specific Disturbance Types

| Disturbance | Signature | Recommended Approach |
| --- | --- | --- |
| Broadband white noise | Flat spectrum | Reduce bandwidth, oversample, average |
| Narrowband tone (spindle, mains, resonance) | Sharp spectral peak | Notch filter, moving-average null placement, source balancing or isolation |
| Harmonics of a rotating disturbance | Peaks at integer multiples | Comb filter or synchronous averaging tied to rotation speed |
| Impulsive spikes (EMI, connector glitches) | Isolated large outliers | Median filter, rate limit, improve shielding and connectors |
| Low-frequency drift | Slow wander | Re-zero strategy, temperature compensation, warm-up |
| Step from mechanical event (collision, snap) | True signal, not noise | Preserve with fast, low-lag path for detection |
| Quantization steps | Staircase at low signal levels | Oversample, dither, increase gain or ADC resolution |
| Aliased content | Spurious low-frequency signal | Analog anti-aliasing, higher sampling rate |
| 50/60 Hz mains pickup | Peak at mains frequency | Shielding, grounding, notch, integration over mains cycles |

#### Synchronous Averaging for Periodic Disturbances

When the disturbance is tied to a known rotation (a spindle or a grinder) and a once-per-rev trigger exists, average the signal over many revolutions, aligned to the trigger:

$$\bar{x}(\theta) = \frac{1}{K}\sum_{j=1}^{K}x_j(\theta)$$

Uncorrelated noise falls as $1/\sqrt{K}$, while the periodic component remains and can be identified and subtracted. Subtracting the estimated periodic disturbance removes it from the contact signal without adding lag [Inference: effectiveness depends on disturbance stability and trigger quality].

### Signal Validity and Fault Detection

Conditioning is also responsible for indicating when the signal cannot be trusted.

- **Saturation detection**: flag when any channel is near the ADC limit or the rated range
- **Open or shorted bridge detection**: monitor bridge excitation and common-mode levels, or use built-in diagnostics
- **Stale data detection**: use sequence counters and timeouts to detect dropped or frozen samples
- **Range and rate checks**: reject values beyond physical limits or changing faster than physically possible
- **Redundant channels**: sensors with more than six channels allow consistency checks between redundant bridges, since the six computed wrench components must be consistent with the extra channels
- **Diagnostic on temperature**: out-of-range internal temperature flags unreliable compensation

Define safe reactions (hold, stop, revert to position control, or limit force) when the signal is declared invalid [Inference: the required reaction depends on the application risk assessment].

### Practical Setup and Tuning Procedure

1. **Baseline noise measurement**: with the tool mounted, the robot stationary, and no contact, record several seconds to minutes of raw data at the highest available rate. Compute RMS noise per axis and the power spectrum.
2. **Process-on noise measurement**: repeat with spindles, drives, welding, and vacuum active but no contact, and compare spectra.
3. **Identify dominant disturbances**: match spectral peaks to sources (rotation speeds, mains, resonances, servo frequencies).
4. **Fix at the source first**: correct grounding and shielding, isolate vibration, re-route cables, and balance tools.
5. **Configure the sensor's internal filter and data rate** to the widest bandwidth the application needs, not narrower, and avoid redundant downstream filters.
6. **Select the control-loop filter** based on crossover frequency and required phase margin, with notches only at stable, identified tones.
7. **Verify with a step or contact test**: measure the rise time and delay of the filtered signal against a known contact event.
8. **Validate under all operating conditions**, including different postures, tool orientations, temperatures, and process states.
9. **Document the filter chain** (location, type, cutoff, delay) so that later changes do not stack filters unknowingly.
10. **Monitor in production**: log noise level as a health indicator, since rising noise can indicate cable wear, loosening mounts, or contamination.

```mermaid
flowchart TD
    A[Noise problem observed] --> B[Record unloaded raw data with process off]
    B --> C[Record unloaded raw data with process on]
    C --> D{Noise increases with process on?}
    D -- "Yes" --> E[Identify source by spectrum: EMI, vibration, ground loop]
    D -- "No" --> F[Inspect electronics, cabling, and compensation]
    E --> G{Electrical or mechanical?}
    G -- "Electrical" --> H[Fix grounding, shielding, cable routing, digitize at sensor]
    G -- "Mechanical" --> I[Isolate source, balance, stiffen stack, re-route cables]
    F --> J[Check gravity and inertial compensation, cable forces, thermal drift]
    H --> K[Re-measure]
    I --> K
    J --> K
    K --> L{Residual noise within requirement?}
    L -- "No" --> M[Tune filters: notch, cutoff, oversampling]
    M --> N[Check loop phase margin and delay]
    N --> K
    L -- "Yes" --> O[Document configuration and release]
```

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Noise increases only when a drive, spindle, or welder is active | EMI coupling or vibration | Check shielding and grounding, use digital transmission, isolate vibration |
| Periodic ripple at a fixed frequency | Rotating disturbance, mains pickup, or servo ripple | Identify by spectrum, apply notch or synchronous averaging, improve source balance |
| Slowly wandering zero | Thermal drift, creep, or ground-loop offsets | Warm-up, re-zero strategy, temperature compensation, check grounding |
| Force loop oscillates when filter is tightened | Added phase lag reduced stability margin | Raise cutoff, use a lower-delay filter, reduce loop gain |
| Force loop is noisy and chatters | Cutoff too high, derivative term amplifying noise | Lower cutoff modestly, use a filtered derivative, reduce derivative gain |
| Contact detected late | Excess filtering or long bus latency | Use a low-lag detection path, reduce filter order, shorten latency |
| Spurious low-frequency signal | Aliasing of high-frequency content | Add or improve the anti-aliasing filter, raise sample rate, oversample |
| Spikes in the data | Connector glitch, EMI burst, or ADC errors | Add median or rate-limit rejection, fix the cable and shield, replace connectors |
| Stair-stepped low-level signal | Quantization | Increase gain, oversample, use a higher-resolution ADC |
| Readings change when the cable is moved | Triboelectric noise, cable stiffness force, or parasitic capacitance change | Use robot-rated cable, add strain relief, move electronics to the sensor |
| Sample timing irregular | Bus jitter or non-deterministic network | Use a deterministic fieldbus, time-stamp at the sensor, isolate the network segment |
| Compensated signal noisy only at some postures | Compensation error or cable forces, not electronic noise | Re-identify tool parameters, run a contact-free orientation sweep, re-route cables |
| Total noise higher than the datasheet suggests | Mounting stress, environmental sources, or additional downstream filters missing | Measure at the sensor output, then move down the chain to locate the addition |
| Different noise level after tool change | Different vibration and cable behavior | Re-measure per tool and store per-tool filter settings |

### Safety and Reliability Considerations

- A conditioned, filtered signal from a standard F/T sensor is generally an **equipment and process signal**. It is **not safety-rated by default**. Use in a safety function, such as force limiting for human contact, requires a risk assessment and an architecture with the required performance level, for example under ISO 13849-1, with robot and collaborative requirements addressed per ISO 10218 and ISO/TS 15066 [verify current editions and applicability].
- Filter delay reduces the speed of any force-limit reaction. For force thresholds that protect people or equipment, include the filter and bus delay in the reaction time budget, and consider a separate low-delay path for limit checking.
- Heavy smoothing can hide short force peaks. A peak shorter than the filter time constant is attenuated, so limit checks based on filtered data can under-report impact forces [Inference: attenuation depends on the filter and the pulse shape].
- Detect and react safely to invalid data: saturation, stale samples, open circuits, and communication loss.
- Manufacturer specifications (noise density, bandwidth, filter options, latency) vary by model, so validate on the actual installation with the actual process running.

### Implementation Checklist

1. Measure baseline and process-on noise, and compute per-axis RMS and spectra.
2. Digitize at the sensor and use a shielded, deterministic digital link where possible.
3. Verify grounding, shield termination, cable separation, and strain relief.
4. Ensure an anti-aliasing filter or adequate oversampling before decimation.
5. Set the data rate and internal filter to match, but not exceed, the application's bandwidth needs.
6. Choose control-loop filters from the loop crossover frequency and phase margin budget.
7. Add notches only at stable, identified disturbance frequencies, and adapt them if the source varies.
8. Use outlier rejection before linear filtering.
9. Use filtered (not raw) differentiation wherever force rate is used.
10. Account for total delay (conversion, filter, bus, controller) in loop design and in safety reaction times.
11. Implement saturation, stale-data, and range checks with defined safe reactions.
12. Document the complete filter chain and monitor noise level over time as a health indicator.

### Conclusion

Signal conditioning, filtering, and noise management determine how much of a force/torque sensor's potential is actually available to the robot. Good practice starts with the physics: reject interference early through shielding, grounding, differential signaling, and digitization at the sensor; choose excitation, gain, and ADC settings that place the signal well above the electronic noise floor without saturating; and prevent aliasing with an analog filter or oversampling. Digital filtering then trades noise against delay, and in force-controlled applications that trade is a stability decision, so cutoffs must be chosen relative to the loop crossover frequency and the total loop delay. Because many apparent noise problems are actually mechanical or compensation errors, the most effective sequence is to measure, identify the source by its spectrum, fix it at the source, and only then tune filters, verifying the result under real process conditions and monitoring it over time.

**Related Topics**

- Strain gauge, capacitive, and optical sensing technologies
- Six-axis force/torque sensor principles
- Sensor mounting, calibration, and gravity compensation
- Digital filter design (FIR, IIR, Bessel, notch) and phase delay analysis
- Sigma-delta ADC architectures and oversampling
- Grounding, shielding, and EMC practices for robot cells
- Fieldbus timing, latency, and jitter (EtherCAT, CAN, Ethernet)
- Admittance and impedance control loop stability with delayed force feedback
- Contact and collision detection using filtered force signals
- Vibration analysis and isolation for tool-mounted sensors