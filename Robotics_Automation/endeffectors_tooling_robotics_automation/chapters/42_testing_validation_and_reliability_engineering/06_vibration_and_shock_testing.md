## Vibration and Shock Testing


### Purpose and Scope

Vibration and shock testing verifies that an end-effector, gripper, tool changer, sensor, cable assembly, or process tool survives and keeps functioning under the dynamic mechanical loads of its life: robot motion, process-induced vibration, collisions, transport, and handling. It also identifies resonances that degrade positioning accuracy, grip stability, or sensor signal quality.

Three goals are served:

- **Survival and durability:** confirm that structure, fasteners, joints, connectors, and electronics tolerate vibration and shock without fracture, loosening, or permanent damage.
- **Functional integrity:** confirm that the device performs within specification during and after exposure (for example no spurious sensor trips, no grip release, no lock failure).
- **Dynamic characterization:** measure natural frequencies, damping, and mode shapes to avoid resonance with robot motion or process excitation.

Vibration is a continuing oscillatory load, and shock is a short-duration transient. Severity levels, durations, and acceptance limits are application specific, and values here are illustrative. The governing standard, customer specification, or measured environment defines what applies.

### Core Definitions

| Term | Meaning |
| --- | --- |
| **Vibration** | Oscillatory motion about an equilibrium point, characterized by frequency, amplitude, and waveform |
| **Shock** | Transient excitation of short duration (typically milliseconds) with high acceleration |
| **Sine vibration** | Single-frequency excitation, applied as a fixed frequency (dwell) or a sweep |
| **Random vibration** | Broadband stochastic excitation described statistically by a power spectral density |
| **PSD (power spectral density)** | Distribution of mean-square acceleration over frequency, in $g^2/\text{Hz}$ |
| **$g_{rms}$** | Root-mean-square acceleration, the square root of the area under the PSD |
| **Resonance** | Frequency at which the response amplitude peaks due to low damping |
| **Transmissibility $Q$** | Ratio of response to input amplitude at resonance, roughly $1/(2\zeta)$ |
| **Damping ratio $\zeta$** | Fraction of critical damping |
| **Shock Response Spectrum (SRS)** | Maximum response of a series of single-degree-of-freedom oscillators to a shock input, plotted versus oscillator natural frequency |
| **Sweep rate** | Rate of frequency change, in octaves per minute |
| **Control accelerometer** | Sensor at the fixture interface that closes the shaker control loop |
| **Response accelerometer** | Sensor on the specimen that records its dynamic response |
| **Fixture** | Adapter that mounts the specimen to the shaker or shock machine |
| **Shaker (exciter)** | Electrodynamic or servo-hydraulic device that produces vibration |

### Dynamic Environments for End-Effectors

| Source | Character | Typical concern |
| --- | --- | --- |
| Robot acceleration and deceleration | Low-frequency inertial loading, transient | Payload inertia, structural fatigue, grip slip |
| Robot joint and gearbox excitation | Narrowband and harmonic vibration | Resonance coupling, accuracy loss |
| Servo and controller interaction | Limit cycles and oscillation | Settling time, overshoot |
| Collision and crash | High-amplitude shock | Breakage, overload clutch trip, sensor damage |
| Dropped or impacted parts | Local shock | Jaw and pad damage |
| Process vibration (machining, ultrasonic, impact tools, riveting) | Broadband or tonal, high frequency | Fatigue, loosening, sensor noise |
| Pneumatic and vacuum pulses | Pressure-induced vibration | Cup flutter, tubing fatigue |
| Cable and hose motion | Dynamic flexing | Conductor and connector fatigue |
| Transport and handling | Road, rail, air, forklift, drop | Damage before installation |
| Installation and maintenance | Handling shock, drops | Bent or cracked parts |
| Nearby machinery (presses, stamping) | Floor-borne shock and vibration | Sensor false trips |

(svg_diagram) shows the relation between the excitation types and standard test types.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="100%" role="img" aria-labelledby="t1">
<title id="t1">Dynamic Environment to Test Type Mapping (svg_diagram)</title>
<rect width="700" height="300" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Dynamic Environment to Test Type Mapping (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">
<rect x="20" y="55" width="170" height="40" rx="6" fill="#eef3fa" stroke="#444444" /><text x="105" y="80">Robot motion and gearbox</text>
<rect x="20" y="115" width="170" height="40" rx="6" fill="#eef3fa" stroke="#444444" /><text x="105" y="140">Process and tool vibration</text>
<rect x="20" y="175" width="170" height="40" rx="6" fill="#eef3fa" stroke="#444444" /><text x="105" y="200">Collision and drops</text>
<rect x="20" y="235" width="170" height="40" rx="6" fill="#eef3fa" stroke="#444444" /><text x="105" y="260">Transport and handling</text>
<rect x="470" y="55" width="200" height="40" rx="6" fill="#fdf2e9" stroke="#444444" /><text x="570" y="80">Sine sweep and resonance dwell</text>
<rect x="470" y="115" width="200" height="40" rx="6" fill="#fdf2e9" stroke="#444444" /><text x="570" y="140">Random vibration (PSD)</text>
<rect x="470" y="175" width="200" height="40" rx="6" fill="#fdf2e9" stroke="#444444" /><text x="570" y="200">Mechanical shock (SRS or pulse)</text>
<rect x="470" y="235" width="200" height="40" rx="6" fill="#fdf2e9" stroke="#444444" /><text x="570" y="260">Bump, drop, packaged transport</text>
</g>
<g stroke="#444444" stroke-width="2" fill="none" marker-end="url(#m1)">
<line x1="190" y1="75" x2="468" y2="75" /><line x1="190" y1="135" x2="468" y2="135" /><line x1="190" y1="195" x2="468" y2="195" /><line x1="190" y1="255" x2="468" y2="255" />
</g>
</svg>

### Standards and Guidance Landscape

| Standard | Topic | Relevance |
| --- | --- | --- |
| **IEC 60068-2-6** | Test Fc: vibration (sinusoidal) | Sine sweep and dwell endurance |
| **IEC 60068-2-64** | Test Fh: vibration, broadband random | Random vibration with a PSD |
| **IEC 60068-2-27** | Test Ea: shock | Half-sine, sawtooth, trapezoidal pulses |
| **IEC 60068-2-29** | Test Eb: bump | Repeated lower-level shocks (withdrawn or superseded in some editions, check status) |
| **IEC 60068-2-31** | Test Ec: rough handling shocks (drop and topple) | Handling shocks for equipment |
| **IEC 60068-2-47** | Mounting of specimens for vibration, impact, and similar tests | Fixture and mounting guidance |
| **IEC 60068-2-57** | Test Ff: vibration, time-history and sine-beat method | Time-history replay |
| **IEC 60068-2-80** | Test Fi: mixed-mode vibration | Sine-on-random and similar |
| **IEC 60068-2-81** | Test Ei: shock response spectrum synthesis | SRS-based shock testing |
| **IEC 60068-3-8 / -3-3** | Guidance for vibration and seismic tests | Selection of test procedures |
| **IEC 61373** | Railway applications: shock and vibration tests | Equipment on rail vehicles |
| **ISO 16750-3** | Road vehicles: mechanical loads | Automotive electrical and electronic equipment |
| **ISO 13355 / ASTM D4169 / ASTM D999 / ISTA** | Packaged transport vibration and drop | Transport simulation of packaged products |
| **MIL-STD-810 (Methods 514, 516)** | Vibration and shock | Widely borrowed method set [Unverified: edition and method numbering differ] |
| **MIL-STD-202 / JESD22-B103, B104** | Electronic component vibration and shock | Subcomponent qualification |
| **ISO 10816 / ISO 20816 series** | Mechanical vibration: evaluation by measurement on machines | Condition and vibration severity measurement on machines |
| **ISO 2041** | Mechanical vibration, shock, and condition monitoring: vocabulary | Terminology |
| **ISO 5348** | Mechanical mounting of accelerometers | Sensor mounting practice |
| **ISO 16063 series** | Methods for calibration of vibration and shock transducers | Accelerometer calibration |
| **ISO 7626 series** | Experimental modal analysis: frequency response measurements | Modal testing methods |
| **ISO 9283** | Manipulating industrial robots: performance criteria | Settling time and overshoot context for dynamic behavior |
| **ISO 10218-1 / -2, ISO/TS 15066** | Robot and collaborative safety | Impact and collision validation context |
| **IEC 60529 / IEC 60068 series** | Ingress and environmental testing | Combined environmental testing |
| **ISO/IEC 17025** | Laboratory competence | Accredited testing |

Always confirm the edition in force and whether the method has been superseded. Severity levels differ between standards and between editions.

### Vibration Fundamentals

#### Single Degree of Freedom Model

An end-effector mounted on a robot flange can be modeled, to first order, as a mass $m$ on a spring $k$ and damper $c$. The natural frequency and damping ratio are:

$$f_n=\frac{1}{2\pi}\sqrt{\frac{k}{m}},\qquad \zeta=\frac{c}{2\sqrt{k\,m}}$$

For base excitation, with frequency ratio $r=f/f_n$, the absolute transmissibility is:

$$T(r)=\sqrt{\frac{1+(2\zeta r)^2}{(1-r^2)^2+(2\zeta r)^2}}$$

At resonance ($r\approx1$) and low damping, the peak is approximately:

$$Q\approx\frac{1}{2\zeta}$$

Isolation (response smaller than input) occurs only above $r=\sqrt{2}$, while below it the structure amplifies the input. Stiff, lightweight end-effectors with high $f_n$ avoid robot-frequency excitation, whereas compliant elements such as long cantilevered tools and vacuum bellows can resonate within the robot's excitation range. Real end-effectors are multi-degree-of-freedom systems with many modes, so the SDOF model is a screening tool.

(svg_diagram) shows the transmissibility curves for several damping ratios.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="100%" role="img" aria-labelledby="t2">
<title id="t2">Base-Excitation Transmissibility (svg_diagram)</title>
<rect width="640" height="340" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Base-Excitation Transmissibility (svg_diagram)</text>
<line x1="70" y1="50" x2="70" y2="270" stroke="#444444" stroke-width="2" />
<line x1="70" y1="270" x2="600" y2="270" stroke="#444444" stroke-width="2" />
<line x1="70" y1="190" x2="600" y2="190" stroke="#cccccc" stroke-dasharray="4 4" />
<line x1="300" y1="50" x2="300" y2="270" stroke="#cccccc" stroke-dasharray="4 4" />
<polyline points="70,185 150,175 230,140 285,70 310,60 350,120 420,190 520,235 600,250" fill="none" stroke="#c0392b" stroke-width="3" />
<polyline points="70,190 150,184 230,170 285,128 310,122 350,165 420,215 520,250 600,260" fill="none" stroke="#2c7fb8" stroke-width="3" />
<g font-family="sans-serif" font-size="12" fill="#222222">
<text x="330" y="66" fill="#c0392b">Low damping (high Q)</text>
<text x="330" y="140" fill="#2c7fb8">Higher damping</text>
<text x="60" y="194" text-anchor="end">1</text>
<text x="300" y="288" text-anchor="middle">r = 1 (resonance)</text>
<text x="450" y="205">r = 1.414 (isolation begins)</text>
<text x="335" y="310" text-anchor="middle">Frequency ratio f / fn (schematic)</text>
<text x="28" y="160" transform="rotate(-90 28,160)" text-anchor="middle">Transmissibility</text>
</g>
<text x="320" y="328" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Curve shapes are schematic. Amplification occurs below r = 1.414 and attenuation above it.</text>
</svg>

#### Sine Vibration Relations

For harmonic motion with displacement amplitude $X$ (peak) at frequency $f$:

$$v=2\pi f X,\qquad a=(2\pi f)^2 X$$

so acceleration amplitude in $g$ units (with $g=9.80665$ m/s²) is $a/g$. At low frequency, a fixed acceleration implies a large displacement, so sine tests often use a displacement limit at low frequency and an acceleration limit at high frequency. The crossover frequency where both are equal is:

$$f_c=\frac{1}{2\pi}\sqrt{\frac{a_{max}}{X_{max}}}$$

**Example**

A test specifies 0.35 mm peak displacement at low frequency and 5 $g$ peak acceleration at high frequency. With $a_{max}=5\times9.80665=49.03$ m/s² and $X_{max}=0.35\times10^{-3}$ m:

$$f_c=\frac{1}{2\pi}\sqrt{\frac{49.03}{0.35\times10^{-3}}}=\frac{1}{2\pi}\sqrt{140086}\approx\frac{374.3}{6.283}\approx59.6\text{ Hz}$$

Below about 60 Hz the displacement limit governs and above it the acceleration limit governs. The values are illustrative.

#### Sweep Rate

For a logarithmic sweep at $R_s$ octaves per minute from $f_1$ to $f_2$, the sweep time is:

$$t=\frac{\log_2(f_2/f_1)}{R_s}$$

Sweeping from 10 Hz to 500 Hz at 1 octave per minute takes about $\log_2(50)\approx5.64$ minutes per pass. A slow sweep is needed for lightly damped resonances to build up fully.

#### Random Vibration Relations

A random vibration specification gives a PSD $W(f)$ in $g^2/\text{Hz}$. The overall RMS level is:

$$g_{rms}=\sqrt{\int_{f_1}^{f_2}W(f)\,df}$$

For a flat (white) PSD of level $W_0$ between $f_1$ and $f_2$:

$$g_{rms}=\sqrt{W_0\,(f_2-f_1)}$$

For a PSD segment sloping between two points $(f_a,W_a)$ and $(f_b,W_b)$ on log-log axes, the slope $s$ in dB per octave and the segment area are:

$$s=\frac{10\log_{10}(W_b/W_a)}{\log_2(f_b/f_a)},\qquad \text{exponent } n=\frac{\ln(W_b/W_a)}{\ln(f_b/f_a)}$$



$$\text{Area}=\begin{cases}\dfrac{W_a f_a}{n+1}\left[\left(\dfrac{f_b}{f_a}\right)^{n+1}-1\right] & n\neq-1\\[2ex] W_a f_a\ln\left(\dfrac{f_b}{f_a}\right) & n=-1\end{cases}$$

The instantaneous acceleration of a Gaussian random signal exceeds $1\sigma$ about 32% of the time, $2\sigma$ about 4.6%, and $3\sigma$ about 0.27% of the time. Shaker control systems usually clip the drive signal at about $3\sigma$ to $3.5\sigma$ unless a larger crest factor is specified.

The Miles equation estimates the peak response of an SDOF system to a flat random input as:

$$g_{rms,\,resp}\approx\sqrt{\frac{\pi}{2}\,f_n\,Q\,W(f_n)}$$

where $W(f_n)$ is the input PSD at the natural frequency. It assumes a flat PSD near resonance, lightly damped SDOF behavior, and is a first estimate only [Unverified for complex structures]. The $3\sigma$ response is then commonly taken as three times this RMS value.

**Example**

A flat random profile of $W_0=0.04\ g^2/\text{Hz}$ from 20 Hz to 2000 Hz:

$$g_{rms}=\sqrt{0.04\times(2000-20)}=\sqrt{79.2}\approx8.9\ g_{rms}$$

A bracket resonating at $f_n=300$ Hz with $Q=20$ gives:

$$g_{rms,\,resp}\approx\sqrt{\frac{\pi}{2}\times300\times20\times0.04}=\sqrt{377}\approx19.4\ g_{rms}$$

so the $3\sigma$ peak is about 58 $g$ at that bracket. These are illustrative estimates, and the real response depends on mode shape and mounting.

#### Fatigue Damage in Random Vibration

Steinberg's approach and related methods estimate the cumulative damage of random vibration by combining the S-N curve (Basquin form, $N\,S^b=\text{const}$) with the distribution of stress peaks. A commonly used three-band approach counts $1\sigma$, $2\sigma$, and $3\sigma$ stress levels occurring for 68.3%, 27.1%, and 4.33% of the time and sums $n_i/N_i$ by Miner's rule. The expected number of cycles at a resonance is approximately $f_n\,T$ (the positive zero-crossing rate is close to the natural frequency for a narrowband response), and the specific exponents come from material fatigue data [Unverified for any specific alloy]. For structural parts, a more rigorous alternative is the Dirlik or narrowband spectral fatigue method applied to a finite element stress PSD.

#### Resonance and Fatigue Link

For a resonant part with natural frequency $f_n$, the number of stress cycles accumulated during a test of duration $T$ is approximately:

$$N\approx f_n\,T$$

A 300 Hz resonance exposed for one hour accumulates about $1.1\times10^{6}$ cycles, which shows why even short vibration tests can induce high-cycle fatigue in resonant brackets, cables, and solder joints.

**Key Points**

- Amplification near resonance, often a factor of 10 to 50 for lightly damped metal structures, dominates failures, and the input level alone does not indicate stress.
- Resonant fatigue accumulates cycles very quickly because of high frequency.
- Displacement governs at low frequency and acceleration at high frequency in sine specifications.

### Shock Fundamentals

#### Shock Pulses

Classical shock pulses defined in standards include the half-sine, terminal-peak sawtooth, and trapezoidal pulses, each specified by peak acceleration and duration. For a half-sine pulse of peak $A_p$ and duration $D$, the velocity change (area under the curve) is:

$$\Delta v=\frac{2}{\pi}A_p\,D$$

and for an ideal sawtooth (triangular), $\Delta v=\tfrac{1}{2}A_p D$. For a drop onto a rigid surface from height $h$, the impact velocity and the equivalent rebound-free half-sine peak follow from:

$$v=\sqrt{2gh},\qquad A_p\approx\frac{\pi\,v}{2\,D}\quad(\text{no rebound})$$

**Example**

A gripper dropped 0.5 m onto a hard surface with an impact duration of $D=3$ ms, assuming no rebound:

$$v=\sqrt{2\times9.80665\times0.5}\approx3.13\text{ m/s},\qquad A_p\approx\frac{\pi\times3.13}{2\times0.003}\approx1639\text{ m/s}^2\approx167\ g$$

The pulse duration depends strongly on the contact surface and packaging, and rebound raises the peak, so the figure is a rough estimate.

(svg_diagram) shows common classical shock pulse shapes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" width="100%" role="img" aria-labelledby="t3">
<title id="t3">Classical Shock Pulse Shapes (svg_diagram)</title>
<rect width="700" height="260" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Classical Shock Pulse Shapes (svg_diagram)</text>
<g stroke="#444444" stroke-width="2" fill="none">
<line x1="30" y1="190" x2="220" y2="190" /><line x1="250" y1="190" x2="440" y2="190" /><line x1="470" y1="190" x2="660" y2="190" />
</g>
<g fill="none" stroke="#c0392b" stroke-width="3">
<path d="M 50 190 Q 100 70 150 190" />
<polyline points="270,190 270,70 380,190" />
<polyline points="490,190 510,70 610,70 630,190" />
</g>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">
<text x="100" y="215">Half-sine</text>
<text x="325" y="215">Terminal-peak sawtooth</text>
<text x="560" y="215">Trapezoidal</text>
<text x="100" y="75">A peak</text>
<text x="350" y="245">Time (duration D is the base width of each pulse)</text>
</g>
</svg>

#### Shock Response Spectrum

The SRS plots the peak response of a bank of SDOF oscillators (commonly with $Q=10$, that is $\zeta=0.05$) to the shock input, against their natural frequencies. It represents the damage potential across the frequency range and allows different pulse shapes to be compared or synthesized with equivalent severity. Types include maximax (largest absolute response over the pulse and residual period), primary (during the pulse), and residual (after the pulse). SRS is computed in software via a recursive digital filter such as the Smallwood algorithm. For a half-sine pulse, the SRS shows an initial rising region, a plateau, and high-frequency convergence to the peak input acceleration [Unverified: exact shape depends on the pulse and the oscillator damping].

#### Shock Tolerance and Fragility

The shock a component can survive depends on its natural frequencies relative to the pulse. A part with a natural frequency far above the pulse frequency content follows the input, so its peak response is about the input peak. A part with a natural frequency well below it sees much less amplification. Components with natural frequencies near the dominant pulse frequency experience amplification up to about twice the input for a half-sine pulse in an undamped SDOF case [Unverified for multi-mode structures].

#### Collision Impact on End-Effectors

A robot collision produces a force pulse, characterized by the equivalent contact stiffness and decelerating mass. For a mass $m$ striking at speed $v$ against a spring-like contact stiffness $k_c$, the peak contact force is:

$$F_{max}=v\sqrt{k_c\,m}$$

and the stopping distance is $\delta_{max}=v\sqrt{m/k_c}$. Collision protection devices (breakaway clutches, compliance, and overload sensors) are validated by repeated collision tests at defined speeds, measuring trip force, reset repeatability, and damage after the event. For collaborative applications, contact force and pressure limits are validated as part of the collaborative safety process (ISO/TS 15066 and the current edition of ISO 10218-2), which is a safety validation distinct from the structural shock test.

**Key Points**

- Pulse duration and shape matter as much as the peak, since the SRS shows damage potential across frequencies.
- Rebound and contact surface strongly change impact peaks.
- Collision-protection devices need their own validation of trip threshold and reset behavior.

### Test Types

| Test | Description | Typical purpose |
| --- | --- | --- |
| Resonance search (sine sweep) | Low-level sweep over the frequency range to find natural frequencies | Identify modes before endurance exposure |
| Sine endurance (sweep) | Repeated sweeps at specified level and rate (IEC 60068-2-6) | Fatigue and loosening |
| Sine dwell at resonance | Fixed-frequency exposure at identified resonances | Worst-case fatigue |
| Random vibration | Broadband PSD for a specified duration per axis (IEC 60068-2-64) | Realistic, broad excitation endurance |
| Sine-on-random / random-on-random | Tonal peaks superimposed on a broadband floor | Rotating or reciprocating machinery plus broadband noise |
| Time-history replay | Replay of measured acceleration data | Representative of actual robot duty cycle |
| Classical shock | Half-sine, sawtooth, or trapezoid pulses (IEC 60068-2-27) | Impact survival |
| SRS shock | Synthesized waveform matching a target spectrum (IEC 60068-2-81) | Broadband transient environments |
| Bump | Repeated lower-level shocks, many cycles | Handling and transport repetitive impacts |
| Drop and topple | Free fall on a surface at specified heights (IEC 60068-2-31) | Handling damage |
| Packaged transport | Random vibration, drop, and compression of the packaged unit (ISTA, ASTM D4169) | Shipping |
| Robot-mounted dynamic test | Run the end-effector on a robot through high-acceleration trajectories with instrumentation | Real dynamics and coupling, but not a shaker standard test |
| Collision test | Controlled impact into a fixture at defined velocity | Breakaway and overload device validation |
| Modal test | Impact hammer or shaker excitation with FRF measurement | Frequencies, damping, mode shapes (ISO 7626) |
| Combined climatic and vibration | Vibration during temperature or humidity cycling | Interaction of stressors |
| HALT-style step stress | Increasing vibration and temperature until failure | Weakness discovery, not life prediction |

All tests are normally applied in three mutually perpendicular axes, sequentially, unless a multi-axis shaker is used. Test duration per axis is specified by the standard or by the life-equivalence calculation.

### Test Equipment and Setup

#### Equipment

| Equipment | Capability | Notes |
| --- | --- | --- |
| Electrodynamic shaker | Sine, random, shock, time-history from a few Hz to several kHz | Force rating limits payload times acceleration |
| Servo-hydraulic shaker | Large displacement at low frequency | Heavy or long-stroke specimens |
| Slip table | Horizontal axis testing | Table resonances and friction considerations |
| Head expander | Larger mounting area on the shaker | Adds mass and resonances |
| Drop-table shock machine | Half-sine and sawtooth pulses through programmers | Pulse shaped by elastomer or crushable material |
| Pyroshock and hammer systems | High-frequency shock | Specialized, not typical for tooling |
| Free-fall and topple apparatus | Handling drops | Defined surfaces and heights |
| Modal exciters (impact hammer, mini-shaker) | Modal testing | FRF measurement |
| Vibration controller | Closed-loop control from a control accelerometer | Reference spectrum, limiting, abort limits |
| Environmental chamber with shaker | Combined temperature and vibration | Chamber compatible with shaker interface |

The shaker force must satisfy:

$$F=m_{total}\,a_{peak}$$

where $m_{total}$ includes the specimen, fixture, armature, and any head expander. Dynamic force $F$ must stay below the rated sine or random force of the shaker, with margin, and the armature stroke limit must also hold for the required displacement at low frequency.

#### Fixture Design

A fixture should transmit the shaker motion to the specimen without adding its own resonances in the test band. Practical rules:

- Make the fixture stiff and light, with its first resonance well above the upper test frequency (commonly a factor of 2 or more) [Unverified: practice varies].
- Mount the specimen as in service, including the robot mounting plate (ISO 9409-1 interface), tool-changer plate, bolts, and torque values.
- Include representative mass and cables where relevant, and route cables as in the application.
- Avoid mounting through soft materials that add compliance and alter the input.
- Verify the empty fixture by a bare-fixture sweep and by mapping accelerations at multiple points.
- Use dummy loads when the real part is not available only if their mass and stiffness are representative.

#### Instrumentation

- **Control accelerometer:** at the fixture-specimen interface, with the number and averaging method (single-point, multi-point average, or extremal control) specified.
- **Response accelerometers:** on the specimen at points of interest (tool tip, bracket tips, sensor body). Use lightweight sensors so their mass does not alter the response, with triaxial sensors where the response direction is unknown.
- **Mounting:** stud, adhesive, or wax per ISO 5348, with mounted resonance well above the measurement band.
- **Strain gauges:** at critical locations for stress measurement.
- **Laser vibrometer:** non-contact measurement on light structures.
- **Functional monitoring:** electrical continuity, signal integrity, grip force, pressure, and position during exposure.
- **Calibration:** accelerometers calibrated per ISO 16063, with chain traceability, and sampling rate and anti-aliasing set appropriately.
- **Data acquisition:** PSD estimation parameters (frequency resolution, averages, window) are chosen so that the statistical error is acceptable. For a PSD estimated with $n_d$ independent averages, the normalized random error of the estimate is approximately:

$$\varepsilon\approx\frac{1}{\sqrt{n_d}}$$

#### Control Strategies

| Strategy | Description | Application |
| --- | --- | --- |
| Single-point control | One control accelerometer | Simple, rigid fixtures |
| Multi-point average | Mean of several control signals | Larger fixtures |
| Extremal (maximum) control | Control on the highest response among sensors | Conservative, avoids over-testing at any point |
| Force limiting / response limiting | Notching of input to limit force or response at resonances | Avoids unrealistic over-test of resonant specimens |
| Abort limits | Automatic stop on out-of-tolerance | Specimen and shaker protection |

Response or force limiting reflects that rigid-base shaker testing over-tests a resonant specimen compared to a flexible mounting, so notching the input at specimen resonances is common practice in some industries [Unverified: acceptability depends on the governing specification].

### Severity Selection

Severity comes from measured environment data when available, and standards provide defaults when they are not.

| Approach | Description |
| --- | --- |
| **Measured environment** | Record acceleration at the flange or tool during representative robot motion, then derive PSD, SRS, or time history with margin |
| **Standard severity classes** | Select a class (for example from IEC 60068-2-6 or IEC 60068-2-64 recommendations, ISO 16750-3 profiles, or MIL-STD-810 methods) matching the use environment |
| **Customer or application specification** | Specified directly |
| **Life equivalence** | Scale test time and level to represent the lifetime exposure |

#### Test Time Compression and Life Equivalence

For random vibration with fatigue-dominated failure, the equivalent test exposure relation (for the same damage) uses the S-N exponent $b$ (the inverse slope in $N\,S^b=C$):

$$\frac{t_{test}}{t_{use}}=\left(\frac{g_{use}}{g_{test}}\right)^{b}$$

Equivalently, $W_{test}/W_{use}=(t_{use}/t_{test})^{2/b}$ in PSD terms. For metals the exponent is often taken between about 4 and 8 for structures and 2 to 3 for some solder and electronic mechanisms, and the value must come from relevant data [Unverified for any specific part]. Raising level to shorten time risks activating failure modes that would not occur in service, such as yielding or non-linear behavior, so level increase should be limited.

**Example**

A lifetime exposure of 1000 hours at $g_{use}=2\ g_{rms}$ with $b=6$ is compressed into a test at $g_{test}=6\ g_{rms}$:

$$t_{test}=1000\times\left(\frac{2}{6}\right)^{6}=1000\times0.00137\approx1.37\text{ h}$$

The compression is large because of the high exponent, but the test level must remain below levels that would cause failure modes absent in service, and the assumed exponent strongly influences the result. The values are illustrative.

#### Typical Severity Ranges

Illustrative ranges used for industrial equipment are random vibration profiles of a few $g_{rms}$ to about 10 $g_{rms}$ over roughly 10 Hz to 2000 Hz, sine sweeps of about 0.5 $g$ to 5 $g$ for 10 Hz to 500 Hz, and half-sine shocks of about 15 $g$ to 100 $g$ for 6 ms to 11 ms. Actual end-effector requirements can be much lower or higher, for example for tools on impact or percussion processes, and these ranges are not defaults [Unverified for any specific product].

### Test Execution Workflow

```mermaid
flowchart TD
    A["Define dynamic environment and requirements"] --> B["Select tests, levels, axes, and duration"]
    B --> C["Define pass criteria and functional checks"]
    C --> D["Design fixture and verify bare fixture response"]
    D --> E["Instrument specimen, mount as in service"]
    E --> F["Baseline functional test and pre-test resonance search"]
    F --> G["Low-level run to check control and response"]
    G --> H["Full-level exposure per axis"]
    H --> I["Monitor function and log data"]
    I --> J["Post-exposure resonance search and functional test"]
    J --> K{"Resonance shift or function loss?"}
    K -- "No" --> L{"More axes or tests?"}
    L -- "Yes" --> H
    L -- "No" --> M["Report and release"]
    K -- "Yes" --> N["Inspect, failure analysis, root cause"]
    N --> O["Design corrective action"]
    O --> B
```

Detailed steps:

1. **Baseline characterization.** Measure performance (grip force, stroke, position, signal quality, electrical continuity) and take photographs and torque-mark fasteners.
2. **Pre-test resonance search.** Run a low-level sine sweep or low-level random run (for example 0.1 $g$ to 0.5 $g$) in each axis and record the transfer function from the control to each response sensor.
3. **Low-level checks.** Verify control, polarity, and sensor response, and step up levels gradually (for example $-12$ dB, $-6$ dB, $-3$ dB, then full level) for random tests.
4. **Full-level exposure.** Apply the profile for the specified duration in each axis, with functional monitoring where possible.
5. **Post-test resonance search.** Repeat the low-level sweep and compare. A frequency shift (commonly a shift beyond a few percent, or a drop in amplitude) indicates stiffness change, cracking, or loosening [Unverified: threshold varies by specification].
6. **Final functional test and inspection.** Compare with baseline, inspect for cracks, loosened fasteners, witness marks, wear debris, and connector damage, and check torque marks.
7. **Disassembly analysis.** On failure or by sampling, open the device to check internal components, solder joints, and wiring.
8. **Documentation.** Record the profile, achieved spectrum, control tolerances, deviations, results, and photographs, and keep failed parts.

#### Resonance Shift Check

The resonance shift is evaluated from the pre- and post-test frequencies:

$$\Delta f(\%)=\frac{f_{post}-f_{pre}}{f_{pre}}\times100$$

A downward shift usually indicates a loss of stiffness (crack growth, loosening), while an upward shift can indicate seating or contamination. Amplitude changes in the transmissibility peak indicate damping changes (for example in joints or elastomers).

### Modal Testing and Dynamic Characterization

Modal testing identifies the structural dynamics that define whether the end-effector can be excited into trouble by the robot or the process.

- **Impact hammer test:** a force-instrumented hammer strikes the structure at defined points while accelerometers record the response. The frequency response function (FRF) is the ratio of response to force:

$$H(f)=\frac{X(f)}{F(f)}$$

- **Shaker modal test:** random or stepped sine excitation through a stinger gives better coherence for larger structures.
- **Coherence:** values near 1 across the band indicate a linear, low-noise measurement, and low coherence flags nonlinearity, noise, or double hits.
- **Peak picking and curve fitting:** natural frequencies come from FRF peaks, damping from the half-power bandwidth method for well-separated modes:

$$\zeta\approx\frac{f_2-f_1}{2f_n}$$

where $f_1$ and $f_2$ are the frequencies at which the response falls to $1/\sqrt{2}$ of the peak, and $f_n$ is the peak frequency.

- **Operating deflection shapes:** measuring the vibration pattern during operation shows how the tool actually moves.
- **Use of results:** shift modes by stiffening, mass changes, or damping treatments, and avoid excitation harmonics such as the robot's trajectory-related frequencies. Compare against the controller's servo bandwidth to avoid interaction.

The first mode of the end-effector on the flange is often the most relevant for robot dynamic performance, and a general design guideline is to keep it well above the dominant frequency content of the robot's motion [Unverified: specific margins vary by design]. The end-effector's mass and its center-of-gravity offset also change the robot's own dynamics, so payload data should be properly entered in the controller.

**Key Points**

- Pre- and post-test low-level resonance searches are among the most sensitive indicators of structural damage.
- Modal damping is typically low in bolted metal structures, so resonances are sharp, and added damping (elastomer layers, constrained-layer treatments) reduces amplification.
- Coherence checking is needed to trust FRF data.

### Failure Modes in Vibration and Shock

| Component | Typical failure | Mitigation |
| --- | --- | --- |
| Brackets and cantilevered fixtures | Fatigue cracking at resonance, weld toe fracture | Stiffen, shorten cantilevers, add gussets, stress-relief, damping |
| Threaded fasteners | Loosening (transverse vibration), fatigue of bolts | Preload control, locking features, thread-locking compounds, proper joint design |
| Gripper fingers and jaws | Cracks at fillets, slip, wear | Fillet radii, material choice, defined grip force margin |
| Guides and linear bearings | Fretting, brinelling under shock | Preload, hardened surfaces, shock-rated components |
| Pneumatic and vacuum lines and fittings | Fatigue, leak, tube whip | Clamping, strain relief, support spacing |
| Vacuum cups and bellows | Flutter, tearing, part loss | Stiffer cups, guided cups, supports |
| Cables and connectors | Conductor fatigue, intermittent contacts, connector backing-off | Strain relief, flex-rated cables, locking connectors, retention |
| PCB and electronics | Solder joint fatigue, component lead failure, cracked ceramic capacitors | Potting, board stiffening, mounting support, component selection |
| Sensors (force, proximity, vision) | Offset shifts, false trips, cracked sensing elements, lens misalignment | Shock mounting, filtering, rated sensors |
| Tool changer | Fretting at locking surfaces, reduced repositioning accuracy | Preload, wear-resistant surfaces, wear monitoring |
| Compliance and collision devices | Spring fatigue, failure to reset | Cycle testing with shock, rated springs |
| Adhesive and bonded joints | Peel and shear failure under shock | Joint design for shear, surface preparation |
| Internal components (motors, encoders) | Bearing damage, encoder disk breakage | Shock-rated components |

Vibration-induced fastener loosening is a particularly common cause of field failures and is addressed through joint design (adequate preload, lock mechanisms) and verified in the vibration test through torque-mark inspection and, where possible, torque-audit before and after the test.

### Combined Environments and Sequences

Vibration interacts with other stressors, and sequences matter.

| Combination | Interaction exposed |
| --- | --- |
| Vibration at low temperature | Embrittled plastics and stiff elastomers crack, lubricants stiffen |
| Vibration at high temperature | Softened materials, reduced fastener preload, adhesive creep |
| Vibration with thermal cycling | Solder and joint fatigue accelerated |
| Vibration after humidity or chemical exposure | Pre-weakened materials, corrosion-assisted fatigue |
| Vibration with operation (grip cycles, tool rotation) | Dynamic coupling, spurious signals, grip stability |
| Shock after endurance | Latent damage revealed |
| Vibration with fluid or dust exposure | Fretting and ingress |

Sequencing is a test variable. Using separate specimens isolates mechanisms, whereas sequential testing on the same units examines cumulative damage. IEC 60068-1 and 60068-2 guidance on test sequences applies, and the order should be recorded and justified.

### Evaluation and Data Analysis

- **Spectral analysis:** compute PSD, transmissibility, and coherence, and compare the achieved control spectrum with the reference and its tolerance band (for example $\pm3$ dB is a commonly used random tolerance, and the standard defines the actual value) [Unverified: varies by standard].
- **Time-domain statistics:** RMS, peak, crest factor $=a_{peak}/a_{rms}$, and kurtosis for non-Gaussian content.
- **Shock analysis:** pulse tolerance bands (peak and duration), velocity change, SRS comparison with a required spectrum within tolerance.
- **Transfer function trending:** overlay pre- and post-test sweeps and track frequency and amplitude shifts per mode.
- **Functional comparisons:** before-and-after grip force, repeatability, leak rate, signal noise, and accuracy (see accuracy and repeatability testing). Vibration-induced loosening commonly shows as increased TCP scatter.
- **Failure criteria:** defined before testing, covering structural integrity, function during test (performance class A to D as in environmental practice), and functional recovery.
- **Sample size:** several units, because manufacturing and assembly variation change resonances and failure points. For pass-or-fail demonstration, the zero-failure relation applies:

$$n=\frac{\ln(1-C)}{\ln R}$$

with $R=0.90$, $C=0.90$ giving $n\approx22$. Smaller samples are common for qualification and the limitation should be stated.

#### Worked Calculation Script

The following Python script computes the main quantities used in this topic: RMS from a piecewise log-log PSD, Miles equation response, sine crossover frequency, half-sine shock parameters, and life-equivalence time compression.

```python
import math
import numpy as np

G = 9.80665  # m/s^2

def psd_grms(points):
    """RMS from a piecewise log-log PSD.
    points: list of (frequency_Hz, PSD_g2_per_Hz), ascending frequency."""
    area = 0.0
    for (fa, wa), (fb, wb) in zip(points[:-1], points[1:]):
        if abs(fb - fa) < 1e-12:
            continue
        n = math.log(wb / wa) / math.log(fb / fa)
        if abs(n + 1.0) < 1e-9:
            area += wa * fa * math.log(fb / fa)
        else:
            area += wa * fa / (n + 1.0) * ((fb / fa) ** (n + 1.0) - 1.0)
    return math.sqrt(area)

def miles_grms(fn_hz, q, psd_at_fn):
    """Miles equation: response g_rms of an SDOF system to flat random input."""
    return math.sqrt(math.pi / 2.0 * fn_hz * q * psd_at_fn)

def sine_crossover_hz(a_max_g, x_max_m):
    """Frequency where displacement and acceleration limits coincide."""
    return math.sqrt(a_max_g * G / x_max_m) / (2.0 * math.pi)

def sweep_time_min(f1, f2, octaves_per_min):
    return math.log2(f2 / f1) / octaves_per_min

def half_sine_delta_v(a_peak_g, duration_s):
    return 2.0 / math.pi * a_peak_g * G * duration_s

def drop_half_sine_peak_g(height_m, duration_s):
    """Rebound-free half-sine peak estimate for a rigid-surface drop."""
    v = math.sqrt(2.0 * G * height_m)
    return math.pi * v / (2.0 * duration_s) / G

def life_equivalence_time(t_use_h, g_use, g_test, b):
    """Test time for equal fatigue damage; b is the S-N exponent in N*S^b=C."""
    return t_use_h * (g_use / g_test) ** b

def damping_half_power(f1, f2, fn):
    return (f2 - f1) / (2.0 * fn)

flat = [(20.0, 0.04), (2000.0, 0.04)]
print("Flat PSD grms: %.2f" % psd_grms(flat))
print("Miles response grms (fn=300, Q=20): %.1f" % miles_grms(300, 20, 0.04))
print("Sine crossover: %.1f Hz" % sine_crossover_hz(5.0, 0.35e-3))
print("Sweep time 10-500 Hz at 1 oct/min: %.2f min" % sweep_time_min(10, 500, 1.0))
print("Half-sine delta-v (100 g, 6 ms): %.2f m/s" % half_sine_delta_v(100, 0.006))
print("Drop peak (0.5 m, 3 ms): %.0f g" % drop_half_sine_peak_g(0.5, 0.003))
print("Compressed time: %.2f h" % life_equivalence_time(1000, 2.0, 6.0, 6.0))
print("Damping from half-power: %.4f" % damping_half_power(295.0, 305.0, 300.0))
```

**Output**

```text
Flat PSD grms: 8.90
Miles response grms (fn=300, Q=20): 19.4
Sine crossover: 59.6 Hz
Sweep time 10-500 Hz at 1 oct/min: 5.64 min
Half-sine delta-v (100 g, 6 ms): 3.75 m/s
Drop peak (0.5 m, 3 ms): 167 g
Compressed time: 1.37 h
Damping from half-power: 0.0167
```

Printed digits can differ slightly with rounding, so confirm by running the script. All values are illustrative and depend on the assumed inputs.

### Robot-Mounted Dynamic Considerations

Shaker testing does not reproduce the coupling between the end-effector and the robot. Supplementary evaluation on the robot includes:

- **Accelerometer on the tool during representative trajectories** to quantify the actual vibration environment (peak and RMS accelerations, dominant frequencies) and to feed the test severity definition.
- **Settling behavior after fast moves:** the residual vibration decay time at the TCP affects cycle time, placement accuracy, and process quality. ISO 9283 defines pose stabilization time and overshoot as performance criteria.
- **Payload identification:** inaccurate mass, center of gravity, or inertia data in the controller degrades control performance and excites vibration. Dynamic payload identification routines supplied by robot manufacturers are used where available.
- **Frequency response of the robot-tool system:** swept excitation through the servo loop identifies the combined resonance, and a lightweight, stiff tool raises the frequency and widens the usable bandwidth.
- **Input shaping or notch filtering:** controller features can suppress known resonances but do not replace structural design [Unverified: availability and effect depend on controller].
- **Cable and hose dynamics:** dress pack whip at high acceleration is verified at the maximum motion profile.

### Safety and Practical Considerations

- **Personnel safety:** shakers and shock machines store energy, and test areas need guarding, interlocks, and noise protection. Follow the applicable machinery and laboratory safety rules.
- **Specimen safety:** abort limits protect against runaway levels, and ramping to full level avoids unintended over-test. Loose parts can be ejected from a failing specimen, so containment is used for risky tests.
- **Shaker protection:** respect armature stroke, force, velocity, and temperature limits, and avoid exceeding the shaker's rated sine force with the specimen's resonant mass.
- **Hearing protection** during high-level random tests.
- **Fastener torque and thread locking:** apply the production configuration, because a vibration test with unlocked, lightly torqued fasteners can show failures that would not occur in series, and vice versa.

### Common Pitfalls

- Choosing standard severity levels without measuring the real environment.
- Testing a stiff fixture that adds its own resonances, then blaming the specimen.
- Skipping the pre- and post-test resonance search, losing the most sensitive damage indicator.
- Over-testing a resonant specimen on a rigid shaker without considering force or response limiting where acceptable.
- Using unrepresentative mounting (wrong torque, missing lock features, missing cables, dummy mass).
- Relying on sine tests alone for broadband environments, or random tests alone when there are strong tonal sources.
- Ignoring displacement limits at low frequency and exceeding the shaker stroke.
- Testing in only one axis when failures occur in the weak axis.
- Using too high a level to shorten test time and triggering unrealistic failure modes, or using an assumed S-N exponent without data.
- Poor accelerometer mounting, giving low mounted resonance and distorted data.
- Not checking coherence in modal tests, and trusting poor FRF data.
- Failing to monitor function during the test, so intermittent faults are missed.
- Neglecting combined exposures such as vibration at temperature extremes.
- Forgetting that collaborative-safety impact validation is a separate activity from structural shock testing.
- Discarding failed parts without analysis.

**Conclusion**

Vibration and shock testing confirms that end-effectors and tooling survive the dynamic loads of robot motion, processes, collisions, and transport while maintaining function. A sound program defines the dynamic environment from measurement, selects sine, random, shock, and handling tests with justified severity, uses a stiff verified fixture and properly calibrated instrumentation, and brackets every exposure with low-level resonance searches and functional checks. Modal characterization and robot-mounted dynamic measurements complete the picture by revealing how the tool couples with the robot. Credible conclusions rest on representative mounting, adequate sample size, careful spectral and transfer-function analysis, and failure analysis that feeds back into structural design, fastener design, and damping.

**Related Topics**

- Fatigue, life-cycle, and endurance testing under vibration loading
- Environmental testing combined with vibration (temperature, humidity, dust, chemicals)
- Experimental modal analysis and operating deflection shapes (ISO 7626)
- Shock Response Spectrum analysis and synthesis (IEC 60068-2-81)
- Fastener joint design and vibration-resistant locking methods
- Collision detection and breakaway device validation
- Collaborative contact force and pressure validation (ISO/TS 15066)
- Spectral fatigue analysis (Dirlik, narrowband methods) and finite element random response
- Accelerometer selection, mounting, and calibration (ISO 5348, ISO 16063)
- Payload identification and robot dynamic performance
- Cable and dress pack flex-life testing
- Packaged transport simulation (ISTA, ASTM D4169)