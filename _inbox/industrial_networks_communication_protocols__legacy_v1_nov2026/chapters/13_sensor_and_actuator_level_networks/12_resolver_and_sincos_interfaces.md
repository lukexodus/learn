## Resolver and Sin/Cos Interfaces


### Overview

A **resolver** is a rotary electromagnetic angle sensor, built like a small transformer whose coupling between windings varies with shaft angle. A **sin/cos (1 Vpp) encoder** is an optical or magnetic incremental encoder that outputs two analog signals in quadrature, one sine and one cosine per signal period. In both cases the position information is carried by **analog amplitudes**, not by a digital telegram. An analog front end must therefore convert the signals to a digital angle: a resolver-to-digital converter (RDC) or a software demodulator for resolvers, and an interpolator or ADC with arctangent for sin/cos.

These interfaces sit at the sensor and actuator level. They are almost always point-to-point links between a motor or axis feedback device and a servo drive, which then exposes position and speed to a PLC or motion controller over a fieldbus or industrial Ethernet.

```mermaid
flowchart LR
    subgraph RES["Resolver path"]
        EXC["Excitation oscillator and driver"] --> R["Resolver"]
        R -->|"SIN and COS, carrier modulated"| RDC["RDC or ADC plus demodulation"]
    end
    subgraph SC["Sin/Cos path"]
        SCEN["Optical or magnetic scanning"] -->|"A and B, 1 Vpp"| ADC["Differential ADC or interpolator"]
    end
    RDC --> POS["Angle and speed"]
    ADC --> CNT["Period counter plus fine angle"]
    CNT --> POS
    POS --> DRV["Servo drive or controller"]
    DRV --> NET["Industrial network"]
```

**Key Points**

- **Resolvers** have no electronics in the sensor. They tolerate high temperature, shock, vibration, and contamination, which is why they dominate harsh motor feedback applications (machine tools, traction motors, aerospace).
- A resolver gives **absolute position within one electrical revolution** at power-up. Multi-speed designs add finer resolution.
- **Sin/cos (1 Vpp)** encoders provide very high effective resolution through interpolation (often thousands of counts per signal period) and wide bandwidth, but are incremental unless combined with a serial absolute channel.
- Both interfaces are **ratiometric or amplitude-referenced**, so signal quality (offset, gain, phase, harmonics) directly limits accuracy.
- Hybrid encoders pair 1 Vpp tracks with a serial absolute channel, for example HIPERFACE (an asynchronous RS-485 absolute channel plus sin/cos tracks) and EnDat 01/02 (Heidenhain's bidirectional serial interface with parallel 1 Vpp tracks). The serial channel gives absolute position at power-up and the analog tracks give fast, fine feedback during motion.

### Resolver Fundamentals

#### Construction and Principle

A classic resolver has one **rotor winding** and two **stator windings** mounted 90° apart electrically. A **brushless** resolver transfers the excitation to the rotor through a rotary transformer, so there are no slip rings or brushes. A **variable-reluctance (VR) resolver** places all windings on the stator and uses a salient rotor, which makes it cheap and robust, and it is popular in electric vehicle traction motors.

The rotor winding is excited with a sinusoidal carrier:

$$V_{ref}(t)=A\sin(\omega t)$$

The two stator windings deliver amplitude-modulated carriers whose envelopes encode the shaft angle $\theta$:

$$V_{sin}(t)=K A\sin(\omega t+\varphi)\sin\theta$$



$$V_{cos}(t)=K A\sin(\omega t+\varphi)\cos\theta$$

Here $K$ is the **transformation ratio** (commonly in the range of roughly 0.2 to 0.5, device dependent) and $\varphi$ is the carrier phase shift introduced by the resolver and cable.

The angle is recoverable from the **ratio** of the two envelopes, which makes the measurement largely insensitive to changes in excitation amplitude, temperature, and cable attenuation that affect both channels equally:

$$\theta=\operatorname{atan2}(V_{sin},V_{cos})$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 250" width="560" height="250" font-family="sans-serif" font-size="12">
<text x="280" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Resolver Signal Chain (svg_diagram)</text>
<rect x="20" y="90" width="120" height="60" rx="6" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="80" y="115" text-anchor="middle" fill="currentColor">Excitation</text>
<text x="80" y="132" text-anchor="middle" fill="currentColor">2 to 10 kHz</text>
<rect x="210" y="70" width="140" height="100" rx="6" fill="none" stroke="#c05621" stroke-width="2" />
<text x="280" y="105" text-anchor="middle" fill="currentColor">Resolver</text>
<text x="280" y="125" text-anchor="middle" fill="currentColor">rotor R1-R2</text>
<text x="280" y="143" text-anchor="middle" fill="currentColor">stator S1-S3, S2-S4</text>
<rect x="420" y="90" width="120" height="60" rx="6" fill="none" stroke="#2f855a" stroke-width="2" />
<text x="480" y="115" text-anchor="middle" fill="currentColor">RDC or ADC</text>
<text x="480" y="132" text-anchor="middle" fill="currentColor">angle, speed</text>
<line x1="140" y1="120" x2="210" y2="120" stroke="currentColor" stroke-width="2" />
<polygon points="210,120 200,115 200,125" fill="currentColor" />
<text x="175" y="112" text-anchor="middle" fill="currentColor">REF</text>
<line x1="350" y1="100" x2="420" y2="100" stroke="currentColor" stroke-width="2" />
<polygon points="420,100 410,95 410,105" fill="currentColor" />
<text x="385" y="92" text-anchor="middle" fill="currentColor">SIN</text>
<line x1="350" y1="140" x2="420" y2="140" stroke="currentColor" stroke-width="2" />
<polygon points="420,140 410,135 410,145" fill="currentColor" />
<text x="385" y="160" text-anchor="middle" fill="currentColor">COS</text>
<line x1="140" y1="200" x2="540" y2="200" stroke="currentColor" stroke-width="1" stroke-dasharray="4,3" />
<text x="340" y="220" text-anchor="middle" fill="currentColor">Sine and cosine are carrier-modulated by sin(theta) and cos(theta)</text>
<text x="340" y="238" text-anchor="middle" fill="currentColor">The RDC demodulates with the reference and solves for theta</text>
</svg>

#### Terminal Designations and Cabling

A conventional resolver uses three twisted, shielded pairs:

| Pair | Typical designation | Function |
| --- | --- | --- |
| Reference | R1-R2 | Excitation input |
| Sine | S1-S3 | Sine output |
| Cosine | S2-S4 | Cosine output |

Motor feedback cables often also carry a motor temperature sensor (PTC or KTY type) in the same cable, so check the wiring diagram. Designations and connector pinouts vary by manufacturer.

#### Excitation

- **Frequency:** commonly 2 to 10 kHz (some designs reach 20 kHz or more), device dependent.
- **Amplitude:** a few volts RMS up to roughly 10 Vrms for conventional resolvers.
- **Purity:** excitation distortion creates harmonic content in the outputs and adds angle error, so a low-distortion sine is preferable.
- **Source:** dedicated RDC chips contain a programmable oscillator and driver. Software-based systems generate the carrier with a DAC or filtered PWM and a power amplifier or transformer stage.

#### Speed (Pole Pairs) and Multi-Speed Resolvers

A **1X (single-speed)** resolver produces one sine and cosine cycle per mechanical revolution. A **multi-speed** (NX) resolver produces $N$ cycles per revolution, which multiplies the angular resolution by $N$ but leaves an ambiguity of $N$ positions per revolution. The relationship between mechanical and electrical angle is:

$$\theta_{el}=N\,\theta_{mech}$$

For motor commutation, the controller needs the motor electrical angle:

$$\theta_{e,motor}=p\,\theta_{mech}-\theta_{offset}$$

where $p$ is the number of motor pole pairs and $\theta_{offset}$ is the commissioned alignment offset.

**Example**

A motor with $p=4$ and a 1X resolver reading $\theta_{mech}=100^\circ$:

$$\theta_{e,motor}=(4\times100^\circ)\bmod 360^\circ=400^\circ\bmod 360^\circ=40^\circ$$

A **dual-speed** system combines a 1X coarse channel $\theta_c$ and an $N$X fine channel $\theta_f$ to obtain an unambiguous, high-resolution angle:

$$k=\operatorname{round}\!\left(\frac{N\theta_c}{360^\circ}-\frac{\theta_f}{360^\circ}\right)$$



$$\theta=\frac{360^\circ}{N}\left(k+\frac{\theta_f}{360^\circ}\right)$$

The coarse channel must be accurate to better than half a fine period, $360^\circ/(2N)$, otherwise the integer $k$ is chosen wrongly and the position jumps by a whole fine period.

**Example**

With $N=16$, $\theta_c=100^\circ$, and $\theta_f=50^\circ$:

$$k=\operatorname{round}\!\left(\frac{16\times100}{360}-\frac{50}{360}\right)=\operatorname{round}(4.4444-0.1389)=\operatorname{round}(4.3056)=4$$



$$\theta=\frac{360^\circ}{16}\left(4+\frac{50}{360}\right)=22.5^\circ\times4.1389=93.125^\circ$$

The coarse and fine results differ by $6.875^\circ$, which is within the $11.25^\circ$ half-period limit, so the result is consistent.

#### Accuracy and Error Sources

Resolver accuracy depends on grade and design, and typical figures span from a few arc-minutes to tens of arc-minutes. Main contributions are:

- **Amplitude imbalance** between the sine and cosine windings
- **Quadrature error** (windings not exactly 90° apart electrically)
- **Null (zero) offset** between the electrical and mechanical zero
- **Harmonic distortion** of the winding distribution and excitation
- **Phase shift** between reference and signals, caused by cable capacitance, transformer leakage, and temperature
- **Cable and connector effects**, including resistance mismatch and crosstalk

### Resolver-to-Digital Conversion

#### Type II Tracking Converter

The classic RDC is a **closed-loop tracking converter**. It maintains an internal angle estimate $\phi$ and drives the difference between $\theta$ and $\phi$ to zero. Multiplying the received signals by $\cos\phi$ and $\sin\phi$ and subtracting gives:

$$V_{sin}\cos\phi-V_{cos}\sin\phi=KA\sin(\omega t+\varphi)\,\sin(\theta-\phi)$$

A synchronous demodulator, driven by the reference, removes the carrier and leaves an error signal proportional to $\sin(\theta-\phi)\approx\theta-\phi$. An integrator turns this into a velocity signal, and a VCO with an up/down counter integrates the velocity into the digital angle $\phi$. The loop contains two integrators (the velocity integrator and the counter), so it is **Type II**.

```mermaid
flowchart LR
    IN["SIN and COS inputs"] --> MUL["Multiply by cos phi and sin phi, then subtract"]
    MUL --> DEM["Synchronous demodulator driven by reference"]
    DEM --> INT1["Integrator (velocity)"]
    INT1 --> VCO["VCO or digital integrator"]
    VCO --> CNT["Up/down counter, angle phi"]
    CNT --> LUT["Sin and cos of phi from lookup"]
    LUT --> MUL
    CNT --> OUT["Digital angle output"]
    INT1 --> VEL["Velocity output"]
```

Properties of a Type II loop:

- **No steady-state error at constant velocity**, so there is no velocity lag.
- A **finite error at constant acceleration**.
- A **noise versus bandwidth trade-off**. A wide bandwidth tracks fast changes but passes more noise.
- **Ratiometric operation**: a common change in amplitude of both channels does not change the result, as long as the signals stay above the converter's minimum level.
- The velocity output comes directly from the loop and is typically less noisy than differentiating the angle.

#### Loop Dynamics

For a digital loop with normalized signals, using $e=\sin(\theta-\phi)\approx\theta-\phi$:

$$\dot{\omega}=k_i\,e,\qquad\dot{\phi}=\omega+k_p\,e$$

The closed-loop transfer function from input angle to estimated angle is:

$$H(s)=\frac{\phi(s)}{\theta(s)}=\frac{k_p s+k_i}{s^2+k_p s+k_i}$$

Matching the standard second-order form $s^2+2\zeta\omega_n s+\omega_n^2$ gives:

$$k_i=\omega_n^2,\qquad k_p=2\zeta\omega_n$$

The steady-state error for a constant angular acceleration $\alpha$ is:

$$e_{ss}=\frac{\alpha}{k_i}$$

**Example**

Design for $\omega_n=2\pi\cdot1000\ \text{rad/s}=6283.19\ \text{rad/s}$ and $\zeta=0.7$:

$$k_i=\omega_n^2\approx3.948\times10^{7}\ \text{s}^{-2}$$



$$k_p=2\zeta\omega_n=1.4\times6283.19\approx8796\ \text{s}^{-1}$$

For an acceleration of $10^{4}\ \text{rad/s}^2$:

$$e_{ss}=\frac{10^{4}}{3.948\times10^{7}}\approx2.53\times10^{-4}\ \text{rad}\approx0.0145^\circ$$

**Note:** These gains assume the error signal is normalized to unit amplitude. If the input amplitude $a$ varies, the effective loop gain scales with $a$, so real RDCs normalize the signal with ratiometric or automatic gain control stages. In a discrete-time implementation the sampling rate must be well above $\omega_n$ for stability. A common rule of thumb is a factor of ten or more **[Inference]**.

**Example**

A discrete-time tracking observer in Python, assuming the inputs `s` and `c` are already demodulated envelopes normalized to $\sin\theta$ and $\cos\theta$:

```python
import math

class TrackingObserver:
    def __init__(self, kp, ki, dt):
        self.kp, self.ki, self.dt = kp, ki, dt
        self.phi = 0.0      # estimated angle (rad)
        self.omega = 0.0    # estimated velocity (rad/s)

    def update(self, s, c):
        err = s * math.cos(self.phi) - c * math.sin(self.phi)   # about sin(theta - phi)
        self.omega += self.ki * err * self.dt
        self.phi += (self.omega + self.kp * err) * self.dt
        self.phi %= 2.0 * math.pi
        return self.phi, self.omega
```

#### Key RDC Parameters

| Parameter | Meaning |
| --- | --- |
| Resolution | Number of output bits, commonly 10, 12, 14, or 16 |
| Tracking rate | Maximum shaft speed the loop follows without losing lock |
| Bandwidth | Loop bandwidth, set by internal components or programmable |
| Accuracy | Converter error, typically specified in arc-minutes |
| Excitation | Programmable carrier frequency and amplitude, if integrated |
| Interface | Parallel, SPI, or incremental emulation (A, B, Z) |
| Fault flags | LOS (loss of signal), DOS (degradation of signal), LOT (loss of tracking) |

Resolution examples:

| Bits | Counts per revolution | Angular LSB |
| --- | --- | --- |
| 10 | 1024 | $0.352^\circ$ |
| 12 | 4096 | $0.0879^\circ$ ($5.27$ arcmin) |
| 14 | 16384 | $0.0220^\circ$ |
| 16 | 65536 | $0.00549^\circ$ ($19.8$ arcsec) |

At $6000\ \text{rpm}=100\ \text{rev/s}$, a 12-bit converter produces $4096\times100=409{,}600$ counts per second.

Single-chip RDCs include the Analog Devices AD2S1210 family and the Texas Instruments PGA411-Q1 (automotive). Specifications differ by device and revision, so use current datasheets.

#### Software-Based Resolver Evaluation

Many modern servo drives skip the RDC chip and digitize the resolver outputs directly with the MCU or FPGA ADC. Two approaches are common:

1. **Peak sampling.** Sample $V_{sin}$ and $V_{cos}$ at the peak of the carrier. The ratio gives the angle through atan2. The update rate equals the carrier frequency, or twice that if both positive and negative peaks are used with sign correction. This is simple but sensitive to phase shift: sampling off-peak scales both channels equally (so the ratio survives) but reduces signal-to-noise ratio, and any difference in phase between channels causes error.
2. **Synchronous (digital) demodulation.** Oversample the signals at several times the carrier frequency, multiply by sine and cosine references, and low-pass filter (I/Q demodulation). The in-phase component carries the envelope and the quadrature component indicates phase error, which can be used to **track and compensate** cable phase shift.

**Example**

Resolver outputs at the carrier peak for $K=0.5$, excitation peak $A=10\ \text{V}$, and $\theta=30^\circ$:

```python
import math

K, A_pk, theta = 0.5, 10.0, math.radians(30)
v_sin = K * A_pk * math.sin(theta)
v_cos = K * A_pk * math.cos(theta)
angle = math.degrees(math.atan2(v_sin, v_cos))
print(round(v_sin, 4), round(v_cos, 4), round(angle, 3))
```

**Output**

```text
2.5 4.3301 30.0
```

**Example**

Effect of a 1 % gain mismatch on the cosine channel at $\theta=45^\circ$:

```python
import math

eps = 0.01
th = math.radians(45)
angle = math.degrees(math.atan2(math.sin(th), (1 - eps) * math.cos(th)))
print(f"{angle:.3f}")
```

**Output**

```text
45.288
```

The $0.288^\circ$ error is approximately $\epsilon/2$ radians, which is about $17$ arcmin. This shows why gain balance matters.

#### Cable and Phase Considerations

- Use **twisted, shielded pairs** for each of the three resolver circuits, and keep resolver cables away from motor power cables.
- Cable capacitance and inductance shift the carrier phase between reference and signals. Most RDCs tolerate a limited phase error (often specified as a phase lock range), and software demodulators can estimate and correct it.
- Long cables reduce signal amplitude. Ratiometric operation helps, but the signal must stay above the minimum input level.
- Mismatched lead resistances between the sine and cosine pairs cause gain error.
- Update latency has a floor of about one carrier period for peak sampling, so a 10 kHz carrier implies samples up to about 100 µs old.

### Sin/Cos (1 Vpp) Interfaces

#### Signal Definition

An incremental sin/cos encoder outputs two **differential analog signals**, A and B, in quadrature, and usually a reference-mark signal R. A widely used standard is the **1 Vpp** interface:

| Signal | Typical characteristic |
| --- | --- |
| A+, A− | Differential pair, one sine period per scanned line pitch |
| B+, B− | Differential pair, 90° electrical shift from A |
| R+, R− | Reference mark pulse (one or more per revolution or distance-coded) |
| Amplitude | About 1 Vpp differential, nominal (acceptable range is device specific) |
| Common mode | Often about 2.5 V on each leg |
| Termination | About 120 Ω across each differential pair at the receiver |

Some encoders also supply **C and D tracks**, one sin/cos period per revolution, to provide a coarse absolute or commutation position at startup. Legacy designs use a **current interface** (about 11 µApp) in place of the voltage signals, which needs a different receiver.

With the differential amplitude $a$ (peak value), the two channels follow:

$$A=a\sin\phi,\qquad B=a\cos\phi$$

The phase within one period is:

$$\phi=\operatorname{atan2}(A,B)$$

On an ideal encoder the point $(B,A)$ traces a **circle** of constant radius as the shaft turns. Monitoring this radius is a simple, valuable diagnostic:

$$r=\sqrt{A^2+B^2}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 290" width="520" height="290" font-family="sans-serif" font-size="12">
<text x="260" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Sin/Cos Lissajous, Ideal vs Erroneous (svg_diagram)</text>
<line x1="30" y1="150" x2="300" y2="150" stroke="currentColor" stroke-width="1" />
<line x1="165" y1="35" x2="165" y2="265" stroke="currentColor" stroke-width="1" />
<text x="302" y="165" fill="currentColor">cos channel (B)</text>
<text x="172" y="45" fill="currentColor">sin channel (A)</text>
<circle cx="165" cy="150" r="80" fill="none" stroke="#2b6cb0" stroke-width="2" />
<ellipse cx="180" cy="142" rx="68" ry="88" fill="none" stroke="#c05621" stroke-width="2" stroke-dasharray="6,4" transform="rotate(20 180 142)" />
<line x1="340" y1="80" x2="370" y2="80" stroke="#2b6cb0" stroke-width="2" />
<text x="378" y="84" fill="currentColor">Ideal circle</text>
<line x1="340" y1="105" x2="370" y2="105" stroke="#c05621" stroke-width="2" stroke-dasharray="6,4" />
<text x="378" y="109" fill="currentColor">Offset, gain, phase error</text>
<text x="340" y="150" fill="currentColor">Radius = sqrt(A^2 + B^2)</text>
<text x="340" y="170" fill="currentColor">Angle = atan2(A, B)</text>
<text x="340" y="200" fill="currentColor">Ellipse and shifted center</text>
<text x="340" y="218" fill="currentColor">cause interpolation error</text>
</svg>

#### Bandwidth and Signal Frequency

The electrical signal frequency depends on line count and speed:

$$f_{sig}=\frac{n_{lines}\cdot\text{rpm}}{60}\qquad\text{(rotary)}$$



$$f_{sig}=\frac{v}{\lambda}\qquad\text{(linear, signal period }\lambda\text{)}$$

**Example**

A 2048-line encoder at $6000\ \text{rpm}$:

$$f_{sig}=\frac{2048\times6000}{60}=204{,}800\ \text{Hz}\approx205\ \text{kHz}$$

A linear scale with $\lambda=20\ \mu\text{m}$ at $v=1\ \text{m/s}$:

$$f_{sig}=\frac{1}{20\times10^{-6}}=50{,}000\ \text{Hz}=50\ \text{kHz}$$

The receiver bandwidth and ADC sampling rate must comfortably exceed $f_{sig}$. A single sample per signal period is not enough to interpolate, so practical systems sample many times per period at the highest speed.

#### Interpolation and Resolution

**Interpolation** subdivides each signal period into many counts. With $k$ effective interpolation bits per period:

$$\text{counts per revolution}=n_{lines}\cdot2^{k}$$

The usable interpolation depth is limited by noise, offset, gain, and phase errors, not just by ADC bit count. For uncorrelated noise with standard deviation $\sigma_v$ per channel on a signal of peak amplitude $a$, the angle noise within one period is approximately:

$$\sigma_\phi\approx\frac{\sigma_v}{a}\ \text{rad}$$

**Example**

With $a=0.5\ \text{V}$ (1 Vpp differential) and $\sigma_v=1\ \text{mV}$:

$$\sigma_\phi\approx\frac{1\ \text{mV}}{0.5\ \text{V}}=0.002\ \text{rad}$$

For a 2048-line encoder one period spans $360^\circ/2048=0.17578^\circ$ of shaft rotation, so:

$$\sigma_{shaft}=\frac{0.002}{2\pi}\times0.17578^\circ\approx5.6\times10^{-5\,\circ}\approx0.2\ \text{arcsec}$$

#### Absolute Position from Periods and Fine Angle

An incremental sin/cos interface produces a **fine angle** within the period (from atan2) and a **period count** (from zero-crossing or quadrant detection). The combined position is:

$$x=N_{periods}\cdot2^{k}+\text{fine}$$

Care is needed at period boundaries. The counter and interpolator are updated at different instants, so a consistent merge uses the quadrant of the sin/cos pair to decide whether the count has already advanced. A common fault is a jump of one full period caused by a counter/interpolator mismatch near a boundary.

Absolute position at startup comes from one of:

- A serial absolute channel in a **hybrid encoder** (HIPERFACE, EnDat 01 or 02)
- **C/D tracks** read at power-up
- A **homing run** to a reference mark or a distance-coded mark pair

#### Error Model and Compensation

A realistic model for the measured channels is:

$$A=o_A+a_A\cos\phi,\qquad B=o_B+a_B\sin(\phi+\delta)$$

where $o_A,o_B$ are offsets, $a_A,a_B$ are amplitudes, and $\delta$ is the quadrature (phase) error. The three error types produce characteristic angle errors:

| Error | Angle error (per signal period) | Approximate magnitude |
| --- | --- | --- |
| Offset $o$ | Once per period (1st harmonic) | $o/a$ rad |
| Gain mismatch $\epsilon$ | Twice per period (2nd harmonic) | $\epsilon/2$ rad |
| Quadrature error $\delta$ | Twice per period plus a constant shift | about $\delta/2$ rad |
| Harmonic distortion | Higher harmonics | Waveform dependent |

**Example**

An offset of $10\ \text{mV}$ on a $0.5\ \text{V}$ peak signal:

$$\frac{o}{a}=\frac{0.01}{0.5}=0.02\ \text{rad}\approx1.146^\circ\ \text{electrical}$$

On a 2048-line encoder this is $\frac{0.02}{2\pi}\times0.17578^\circ\approx5.6\times10^{-4\,\circ}\approx2.0\ \text{arcsec}$ of shaft angle.

Correction inverts the model. Normalize each channel, then remove the quadrature error:

$$x=\frac{A-o_A}{a_A},\qquad y=\frac{B-o_B}{a_B}$$



$$\phi=\operatorname{atan2}\!\left(\frac{y-x\sin\delta}{\cos\delta},\;x\right)$$

The parameters are obtained by **calibration**:

- **Min/max method:** rotate one or more periods and record the extremes of each channel. Offset is $(max+min)/2$ and amplitude is $(max-min)/2$.
- **Ellipse fitting (Heydemann-style least squares):** fit a conic to the measured $(A,B)$ points and extract offsets, gains, and phase error.
- **Online (adaptive) estimation:** track the running min/max or ellipse parameters during operation to follow temperature and aging.

**Example**

Min/max calibration on synthetic data with $A=0.5\cos\phi+0.02$ and $B=0.45\sin\phi-0.01$ (no phase error), then correcting a point at $\phi=60^\circ$:

```python
import math

def frange():
    return [math.radians(d) for d in range(360)]

A = [0.5 * math.cos(p) + 0.02 for p in frange()]
B = [0.45 * math.sin(p) - 0.01 for p in frange()]

oA, aA = (max(A) + min(A)) / 2, (max(A) - min(A)) / 2
oB, aB = (max(B) + min(B)) / 2, (max(B) - min(B)) / 2
print(round(oA, 3), round(aA, 3), round(oB, 3), round(aB, 3))

phi = math.radians(60)
A_meas = 0.5 * math.cos(phi) + 0.02
B_meas = 0.45 * math.sin(phi) - 0.01

x = (A_meas - oA) / aA
y = (B_meas - oB) / aB
print(f"{math.degrees(math.atan2(y, x)):.3f}")
```

**Output**

```text
0.02 0.5 -0.01 0.45
60.000
```

#### Diagnostics

- **Radius (amplitude) monitoring:** alarm if $r=\sqrt{A^2+B^2}$ falls outside a configured window. Typical drive parameters allow a lower and upper threshold, which should be set from the encoder datasheet.
- **Signal loss:** a missing or shorted line collapses the circle to a line or point.
- **Contamination or misalignment:** the radius modulates at the shaft frequency, and a dirty scale causes slow amplitude drift.
- **Cable fault detection:** a broken wire causes a sudden amplitude change or a constant level.

### Comparison

| Feature | Resolver | Sin/Cos (1 Vpp) | Serial absolute (for reference) |
| --- | --- | --- | --- |
| Sensor electronics | None | Yes (scanning and amplifier) | Yes |
| Signal type | Carrier-modulated analog | Differential analog, DC-coupled | Digital telegram |
| Absolute position | Yes (within one electrical turn) | No (incremental), unless hybrid | Yes |
| Typical resolution | 10 to 16 bits per turn through RDC | Line count times interpolation, often very high | Up to roughly 24 to 37 bits |
| Bandwidth | Limited by carrier frequency | High (hundreds of kHz and above) | Limited by protocol cycle |
| Environmental robustness | Excellent (high temperature, shock) | Moderate (optical), better for magnetic | Moderate |
| Noise sensitivity | Moderate (ratiometric, filtered) | Moderate (analog), mitigated by differential links | Low (CRC protected) |
| Diagnostics | LOS, DOS, LOT flags | Radius monitoring | Rich (alarms, parameters) |
| Cabling | 3 twisted shielded pairs | 3 or more twisted shielded pairs (A, B, R, plus C/D) | Few conductors |
| Typical use | Harsh motor feedback, traction, aerospace | High-precision motion, linear scales | General servo feedback |

### System Integration

#### Position Feedback in a Servo Drive

The drive converts the resolver or sin/cos signals into position and velocity and closes the position, speed, and current loops. The resulting values reach the PLC or motion controller over a fieldbus or industrial Ethernet. In a CiA 402 style drive profile, the drive reports position through the *position actual value* object (0x6064) and speed through the *velocity actual value* object (0x606C). Object availability and scaling depend on the drive.

```mermaid
flowchart LR
    SENS["Resolver or sin/cos encoder"] --> FE["Analog front end"]
    FE --> DEC["Angle decoding (RDC or interpolation)"]
    DEC --> CTL["Current, speed, position loops"]
    DEC --> EMU["Optional A/B/Z encoder emulation"]
    CTL --> FB["Fieldbus or industrial Ethernet"]
    FB --> PLC["PLC or motion controller"]
```

#### Latency and Synchronization

Total feedback latency is the sum of several contributions:

| Component | Typical source |
| --- | --- |
| Sampling or carrier period | Up to one carrier period for resolvers |
| Converter or filter delay | RDC loop lag, digital filter group delay |
| Transfer to controller | SPI read, internal bus |
| Control cycle alignment | Position loop execution interval |

For multi-axis systems the drive typically timestamps the sample and extrapolates to the control instant using velocity, so that axes sample consistently. The extrapolation is:

$$x_{est}(t_k)=x_{meas}+v\,(t_k-t_{sample})$$

#### Encoder Emulation Outputs

Many resolver-based drives provide an **encoder emulation** output (differential A, B, Z, usually RS-422) so that an external controller can read the motor position as an incremental encoder. The emulation resolution is configurable, and the output is derived from the RDC angle, so it includes the RDC's latency and quantization.

#### Commutation and Startup

A resolver delivers absolute angle at power-up, so a synchronous motor can commutate immediately once the resolver-to-motor angle offset is known. A pure incremental sin/cos encoder has no absolute reference, so the drive uses one of the following to find the electrical angle:

- A hybrid encoder's serial absolute channel
- C/D tracks
- A commutation-finding routine (a small controlled movement or an injected signal method)

### Functional Safety Considerations

Both resolvers and sin/cos encoders can be used in safety-related functions, subject to the diagnostic measures of the complete system:

- **Resolver:** the sine and cosine amplitudes must satisfy $\sin^2\theta+\cos^2\theta=1$ after normalization. Monitoring the radius, using an independent second channel, and comparing against a redundant evaluation all contribute to diagnostic coverage.
- **Sin/cos:** radius monitoring plus a cross-check against a second position source (for example, a serial absolute channel) detects many failure modes.
- The achievable safety integrity level (SIL) or performance level (PL) depends on the sensor, evaluation hardware, and diagnostics, so follow the vendor safety manuals and the applicable standards (IEC 61508, ISO 13849, IEC 61800-5-2).

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Position jumps or noise at standstill | Excitation noise, poor shielding, ground loop | Cable shield termination, routing away from motor cables |
| Angle error once per revolution (resolver, 1X) | Amplitude imbalance or null offset | Gain balance, mechanical alignment, calibration |
| Angle error twice per period (sin/cos) | Gain mismatch or quadrature error | Channel gains, phase calibration |
| Loss of tracking (LOT) at high speed | Speed beyond tracking rate, bandwidth too low | RDC tracking rate versus maximum speed |
| Loss of signal (LOS) alarm | Open or shorted cable, wrong excitation, low amplitude | Continuity, excitation voltage and frequency |
| Position drifts with temperature | Phase shift, gain drift | Phase compensation, ratiometric settings |
| Angle offset after motor replacement | Zero alignment changed | Re-commission the resolver zero or electrical offset |
| Interpolation steps visible in speed signal | Low interpolation, quantization, signal errors | Calibration, ADC resolution, filter settings |
| Radius alarm on sin/cos | Dirty scale, wrong supply, amplifier fault | Signal amplitude with oscilloscope, supply voltage |

### Best Practices

- Choose the interface from **environment and requirements**: resolvers for harsh conditions, sin/cos for the highest dynamic precision.
- Use **twisted, shielded pairs** for each differential or signal pair, terminate shields according to the manufacturer's grounding guidance, and separate feedback cables from power cables.
- Match the receiver **termination** and common-mode level to the encoder specification.
- **Calibrate** offset, gain, and phase, and repeat the calibration after hardware replacement.
- Monitor **signal radius** and the converter's fault flags, and expose them as drive diagnostics.
- Set converter **bandwidth and resolution** so that tracking rate and noise match the application's maximum speed and acceleration.
- Verify **excitation amplitude, frequency, and phase** with an oscilloscope during commissioning.
- Document the **resolver pole count, motor pole pairs, direction, and zero offset** to simplify replacement.
- Behavior and limits vary by device and firmware, so confirm parameters against the specific datasheets.

**Conclusion**

Resolvers and sin/cos interfaces both carry position as analog signals, so signal quality sets accuracy. A resolver modulates a carrier with the sine and cosine of the shaft angle, and a tracking RDC or a software demodulator recovers the angle ratiometrically. The result is a rugged, absolute-within-one-turn sensor with moderate resolution. A 1 Vpp sin/cos encoder provides two quadrature analog signals with a very high effective resolution after interpolation, but its accuracy depends on offset, gain, and phase correction, and it needs an absolute reference at startup. Both integrate into servo drives that publish position and velocity to the industrial network.

**Related Topics**

- Resolver-to-digital converter ICs and software resolver decoding on MCUs and FPGAs
- Synchronous demodulation, I/Q processing, and phase compensation
- Interpolation, arctangent algorithms, and CORDIC implementation
- Heydemann and ellipse-fitting calibration methods
- Serial encoder interfaces: SSI, BiSS, EnDat, HIPERFACE, and HIPERFACE DSL
- Incremental TTL/HTL quadrature interfaces and encoder emulation
- RS-422 and RS-485 physical layer design and termination
- Motor commutation, field-oriented control, and electrical angle alignment
- Functional safety for motion feedback (IEC 61508, ISO 13849, IEC 61800-5-2)
- CiA 402 and drive profiles for fieldbus position reporting
- EMC, shielding, and cabling for motor feedback systems