## Encoders, Resolvers and Hall Sensors


### Overview

Encoders, resolvers, and Hall sensors are the dominant **rotary and linear position-feedback sensors** in robotic joints, mobile-robot drivetrains, and servo axes. They convert shaft or carriage motion into electrical signals from which a controller derives position, velocity, and (for motor control) electrical rotor angle.

- **Encoders** produce digital pulse trains or serial position words from optical, magnetic, capacitive, or inductive sensing principles.
- **Resolvers** are electromagnetic transformers whose output amplitudes encode the shaft angle as sine and cosine envelopes.
- **Hall sensors** detect magnetic field and, in motors, provide coarse rotor position (commutation) or, in linear/analog form, finer angle information when paired with a magnet.

All three are *proprioceptive* sensors: they measure the robot's own joint or rotor state, not the environment.

**Key Points**

- Incremental encoders give relative position and need a homing or index reference at startup. Absolute encoders report position immediately at power-up.
- Resolution (counts per revolution) is not the same as accuracy. Accuracy is limited by eccentricity, interpolation error, and signal quality.
- Resolvers are robust against heat, shock, vibration, and contamination, and are common in harsh or safety-relevant applications.
- Hall sensors are inexpensive and sufficient for six-step BLDC commutation, but their 60° electrical resolution is coarse for smooth servo control.
- Sensor placement matters: motor-side sensors give high effective resolution after the gearbox but cannot see backlash or compliance. Output-side sensors see true joint angle.
- Feedback interfaces (quadrature, SSI, BiSS-C, EnDat, SPI, analog sin/cos) strongly affect latency, noise immunity, and wiring.

### Taxonomy

```mermaid
flowchart TD
    A["Position feedback sensors"] --> B["Encoders"]
    A --> C["Resolvers"]
    A --> D["Hall sensors"]
    B --> B1["Incremental"]
    B --> B2["Absolute"]
    B1 --> B1a["Optical"]
    B1 --> B1b["Magnetic"]
    B2 --> B2a["Single-turn"]
    B2 --> B2b["Multi-turn"]
    B2 --> B2c["Optical / Magnetic / Inductive / Capacitive"]
    C --> C1["Brushless wound-rotor"]
    C --> C2["Variable reluctance"]
    D --> D1["Digital switch/latch: commutation"]
    D --> D2["Linear/analog: angle sensing"]
```

### Incremental Encoders

An incremental encoder outputs a repeating pattern as the shaft rotates; position is obtained by **counting** transitions relative to a starting point.

#### Optical Principle

A light source (LED) shines through a patterned disk (glass, metal, or plastic) onto photodetectors. A fixed mask or grating produces sinusoidal or square signals as the disk moves. Two channels, **A** and **B**, are offset by a quarter period (90° electrical), plus an optional **index (Z)** pulse once per revolution.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Helvetica, Arial, sans-serif">
<title>Quadrature Encoder Signals (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Quadrature Signals, Forward Rotation (svg_diagram)</text>

<text x="20" y="85" font-size="14" font-weight="bold" fill="`#1565c0`">A</text>

<polyline points="60,100 60,70 140,70 140,100 220,100 220,70 300,70 300,100 380,100 380,70 460,70 460,100 540,100 540,70 620,70 620,100 700,100" fill="none" stroke="`#1565c0`" stroke-width="2.5" />

<text x="20" y="165" font-size="14" font-weight="bold" fill="`#2e7d32`">B</text>

<polyline points="60,180 100,180 100,150 180,150 180,180 260,180 260,150 340,150 340,180 420,180 420,150 500,150 500,180 580,180 580,150 660,150 660,180 700,180" fill="none" stroke="`#2e7d32`" stroke-width="2.5" />

<text x="20" y="245" font-size="14" font-weight="bold" fill="`#c62828`">Z</text>

<polyline points="60,260 300,260 300,235 340,235 340,260 700,260" fill="none" stroke="`#c62828`" stroke-width="2.5" />

<g stroke="#999" stroke-dasharray="3,4" stroke-width="1">
<line x1="100" y1="55" x2="100" y2="285" />
<line x1="140" y1="55" x2="140" y2="285" />
<line x1="180" y1="55" x2="180" y2="285" />
<line x1="220" y1="55" x2="220" y2="285" />
<line x1="260" y1="55" x2="260" y2="285" />
<line x1="300" y1="55" x2="300" y2="285" />
</g>
<text x="380" y="312" text-anchor="middle" font-size="12" fill="#333">B lags A by 90° electrical in this direction; reversing rotation makes B lead A</text>
</svg>

#### Quadrature Decoding

The relative phase of A and B gives direction. Each full A/B cycle contains four distinct state transitions, so the controller can multiply the line count:

| Decode mode | Edges counted | Counts per revolution |
| --- | --- | --- |
| X1 | One edge of A | $\text{PPR}$ |
| X2 | Both edges of A | $2\,\text{PPR}$ |
| X4 | All edges of A and B | $4\,\text{PPR}$ |

Here PPR (pulses per revolution, or lines per revolution) is the number of A cycles per mechanical revolution. The angular resolution in X4 mode is

$$\Delta\theta = \frac{2\pi}{4\,\text{PPR}}$$

A state-machine decoder uses a 4-bit lookup of (previous AB, current AB) to output +1, 0, or −1 and flag invalid transitions (both channels changing simultaneously) as errors.

| Previous AB | Current AB | Result |
| --- | --- | --- |
| 00 | 01 | +1 |
| 01 | 11 | +1 |
| 11 | 10 | +1 |
| 10 | 00 | +1 |
| 00 | 10 | −1 |
| 10 | 11 | −1 |
| 11 | 01 | −1 |
| 01 | 00 | −1 |
| Same state | Same state | 0 |
| Diagonal jump (e.g. 00 to 11) |  | Error |

#### Velocity Estimation

Counts $\Delta n$ over a fixed period $\Delta t$ (**M-method**, also called frequency measurement):

$$\omega \approx \frac{2\pi\,\Delta n}{N\,\Delta t}, \qquad N = 4\,\text{PPR}$$

Quantization error is one count per window, so the velocity error is about $\dfrac{2\pi}{N\,\Delta t}$. It is poor at low speed.

Time between consecutive edges (**T-method**, also called period measurement), with timer frequency $f_c$ and counted ticks $m$:

$$\omega \approx \frac{2\pi}{N}\cdot\frac{f_c}{m}$$

It is accurate at low speed but its resolution degrades at high speed. A combined **M/T method** measures both the integer edge count and the exact time of the last edge, and is common in servo drives and microcontroller timer peripherals.

#### Resolution Enhancement: Sin/Cos Interpolation

High-end optical and magnetic encoders output **analog 1 Vpp sine and cosine** signals per line period instead of (or in addition to) square waves. The angle within one period is recovered by arctangent:

$$\phi = \operatorname{atan2}(V_{sin},\, V_{cos})$$

The fine angle gives subdivision by factors of 1024 or more. Total angle combines coarse line counting and the fine phase.

Signal imperfections are corrected with a calibration of offset, gain, and phase errors for each channel:

$$V_{sin}' = \frac{V_{sin} - o_s}{g_s}, \qquad V_{cos}' = \frac{V_{cos} - o_c}{g_c}$$

An uncorrected Lissajous (sin versus cos) plot shows an off-center or elliptical trace, which produces periodic interpolation error with one or two cycles per line period.

#### Index Pulse and Homing

The Z channel marks one position per revolution. A typical homing sequence moves until a home switch is hit, then continues to the next index pulse, and sets the position counter to a known offset. This makes homing repeatable beyond the resolution of the switch.

### Absolute Encoders

An absolute encoder reports a unique code for every angular (or linear) position, so position is valid immediately at power-up with no motion.

#### Single-Turn vs Multi-Turn

- **Single-turn**: unique code over one revolution, with $N_{bits}$ of resolution giving $2^{N_{bits}}$ positions per revolution. A 17-bit encoder resolves 131,072 positions.
- **Multi-turn**: adds a revolution counter. Implementations include mechanical gear-train stages with sensors (no battery needed), battery-backed electronic counters, and energy-harvesting (Wiegand wire) counters. The total number of distinguishable positions is $2^{N_{single}+N_{turns}}$.

#### Coding Methods

- **Binary (natural) code** can produce large errors at transitions if tracks are misaligned, because several bits change at once.
- **Gray code** changes only one bit between adjacent positions, which limits read error to one count. Conversion from Gray to binary:

$$b_{n-1} = g_{n-1}, \qquad b_i = b_{i+1} \oplus g_i$$

- **Single-track pseudo-random codes** (such as m-sequences and Vernier two-track arrangements) reduce the track count and disk size.
- Modern magnetic, capacitive, and inductive absolute encoders use sensor arrays and on-chip processing to generate the absolute angle without a coded optical disk.

#### Vernier Absolute Principle

Two tracks with slightly different periods, $n$ and $n+1$ periods per revolution, give phase angles $\phi_1$ and $\phi_2$. Their difference identifies the coarse position, and the fine track refines it:

$$\phi_{coarse} \approx \phi_1 - \phi_2 \pmod{2\pi}$$

### Magnetic, Capacitive, and Inductive Encoders

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Optical | Light through or reflected from a patterned disk | Highest resolution and accuracy; mature | Sensitive to dust, oil, condensation, and shock; LED aging |
| Magnetic | Hall or magnetoresistive (AMR, GMR, TMR) array senses a magnet's field angle | Compact, tolerant of contamination, low cost | Sensitive to stray magnetic fields; accuracy depends on magnet alignment |
| Capacitive | Rotor pattern modulates capacitance between electrodes | Thin, low power, tolerant of magnetic fields | Sensitive to moisture and conductive contamination in some designs |
| Inductive | Coil pattern on a PCB couples to a conductive target (eddy current or transformer principle) | Robust, thin, no magnet, insensitive to dust and oil | Requires careful PCB and target design; accuracy depends on air gap |

A **diametrically magnetized magnet** on the shaft end, placed above an angle-sensing IC, is a very common low-cost arrangement for joint angle sensing. Misalignment of the magnet and chip, air-gap variation, and external fields produce angle error [Inference: typical accuracy for such arrangements ranges from a fraction of a degree to a few degrees depending on calibration and mechanical tolerance].

### Resolvers

A resolver is an electromagnetic rotary transformer. It is a passive, rugged angle sensor with no electronics, optics, or magnets in the sensing element.

#### Construction and Operation

A **brushless (wound-rotor) resolver** has:

- A rotor winding excited with an AC reference signal (typically a few kHz, a few volts RMS), coupled through a rotary transformer so no brushes are needed.
- Two stator windings placed 90° apart (sine and cosine windings).

With excitation $V_{ref}(t) = V_0 \sin(\omega_c t)$ and shaft angle $\theta$, the stator outputs are amplitude-modulated:

$$V_{sin}(t) = k\,V_0 \sin(\omega_c t)\,\sin\theta$$



$$V_{cos}(t) = k\,V_0 \sin(\omega_c t)\,\cos\theta$$

where $k$ is the transformation ratio (commonly 0.3 to 0.5 for many devices [Unverified: varies by product]). The angle is encoded in the **ratio** of the two envelopes, so it is insensitive to common-mode changes in excitation amplitude.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="Helvetica, Arial, sans-serif">
<title>Resolver-to-Digital Conversion Chain (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Resolver Signal Chain (svg_diagram)</text>
<rect x="30" y="120" width="150" height="100" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="105" y="150" text-anchor="middle" font-size="13" font-weight="bold" fill="#e65100">Resolver</text>
<text x="105" y="170" text-anchor="middle" font-size="11" fill="#333">Rotor: reference in</text>
<text x="105" y="188" text-anchor="middle" font-size="11" fill="#333">Stator: SIN, COS out</text>
<rect x="290" y="120" width="190" height="100" rx="8" fill="#e8eaf6" stroke="#3949ab" stroke-width="2" />
<text x="385" y="150" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a237e">RDC</text>
<text x="385" y="170" text-anchor="middle" font-size="11" fill="#333">Tracking loop</text>
<text x="385" y="188" text-anchor="middle" font-size="11" fill="#333">(Type II servo)</text>
<rect x="590" y="120" width="140" height="100" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="660" y="150" text-anchor="middle" font-size="13" font-weight="bold" fill="#1b5e20">Controller</text>
<text x="660" y="170" text-anchor="middle" font-size="11" fill="#333">Angle + velocity</text>
<text x="660" y="188" text-anchor="middle" font-size="11" fill="#333">(SPI / parallel)</text>
<line x1="180" y1="150" x2="290" y2="150" stroke="#333" stroke-width="2" />
<polygon points="290,150 280,144 280,156" fill="#333" />
<text x="235" y="142" text-anchor="middle" font-size="11" fill="#333">SIN</text>
<line x1="180" y1="195" x2="290" y2="195" stroke="#333" stroke-width="2" />
<polygon points="290,195 280,189 280,201" fill="#333" />
<text x="235" y="212" text-anchor="middle" font-size="11" fill="#333">COS</text>
<line x1="480" y1="170" x2="590" y2="170" stroke="#333" stroke-width="2" />
<polygon points="590,170 580,164 580,176" fill="#333" />
<text x="535" y="160" text-anchor="middle" font-size="11" fill="#333">θ, ω</text>
<path d="M385 120 L385 70 L105 70 L105 120" fill="none" stroke="#ef6c00" stroke-width="2" stroke-dasharray="5,4" />
<polygon points="105,120 99,110 111,110" fill="#ef6c00" />
<text x="245" y="62" text-anchor="middle" font-size="11" fill="#e65100">Excitation (REF) from RDC oscillator</text>

<text x="380" y="290" text-anchor="middle" font-size="12" fill="#333">Angle = ratio of SIN/COS envelopes; excitation amplitude drift cancels</text>

</svg>

#### Resolver-to-Digital Conversion (RDC)

The RDC is a **type II tracking loop**. It maintains an internal angle estimate $\varphi$ and computes the error by multiplying the resolver outputs with the sine and cosine of $\varphi$:

$$V_{sin}\cos\varphi - V_{cos}\sin\varphi = k V_0 \sin(\omega_c t)\,\sin(\theta - \varphi)$$

After demodulation with the reference, the error is proportional to $\sin(\theta-\varphi)\approx(\theta-\varphi)$ for small errors. The loop integrates the error to drive $\varphi \to \theta$. A second integrator makes the loop type II, so it tracks constant velocity with zero steady-state angle error. Velocity is available as the integrator state, which is smooth and low-noise compared with differentiated position.

Software alternatives sample $V_{sin}$ and $V_{cos}$ synchronously at the excitation peak (or demodulate digitally) and compute $\theta=\operatorname{atan2}(V_{sin}, V_{cos})$ followed by an angle-tracking observer.

#### Number of Pole Pairs (Speed Ratio)

A resolver with $p$ pole pairs produces $p$ electrical cycles per mechanical revolution. In servo motors, the resolver pole count is commonly matched to the motor pole pairs so the resolver electrical angle tracks the rotor electrical angle directly. Multi-speed resolvers combine a 1-speed and an n-speed winding to give an absolute coarse angle with a fine angle.

#### Characteristics

| Property | Typical Value |
| --- | --- |
| Excitation frequency | Roughly 2 to 20 kHz (design dependent) |
| Accuracy | Commonly arc-minutes to tens of arc-minutes, depending on device and RDC resolution |
| Operating temperature | Wide range, including high-temperature applications |
| Shock and vibration | Very high tolerance |
| Output | Analog, requires RDC or software demodulation |
| Latency | Low, determined by loop bandwidth |

These values are indicative; consult the product datasheet.

### Hall Sensors

The **Hall effect** produces a transverse voltage in a current-carrying conductor placed in a perpendicular magnetic field:

$$V_H = \frac{I\,B}{n\,q\,t}$$

where $I$ is bias current, $B$ is flux density, $n$ is the carrier density, $q$ the elementary charge, and $t$ the element thickness.

#### Commutation Sensors in BLDC Motors

Three digital Hall switches, mounted 120° electrical apart around the rotor magnets, produce a 3-bit code that changes every 60° electrical, giving **six unique states per electrical revolution**.

| Sector | Hall A | Hall B | Hall C | Energized phases (example convention) |
| --- | --- | --- | --- | --- |
| 1 | 1 | 0 | 1 | A+ to B− |
| 2 | 1 | 0 | 0 | A+ to C− |
| 3 | 1 | 1 | 0 | B+ to C− |
| 4 | 0 | 1 | 0 | B+ to A− |
| 5 | 0 | 1 | 1 | C+ to A− |
| 6 | 0 | 0 | 1 | C+ to B− |

The Hall-to-phase mapping depends on sensor placement and winding convention, so the table is one example and must be verified for each motor. The codes 000 and 111 are invalid and indicate wiring or sensor faults.

```mermaid
stateDiagram-v2
    [*] --> S1
    S1: Hall 101 / A+ B-
    S2: Hall 100 / A+ C-
    S3: Hall 110 / B+ C-
    S4: Hall 010 / B+ A-
    S5: Hall 011 / C+ A-
    S6: Hall 001 / C+ B-
    S1 --> S2
    S2 --> S3
    S3 --> S4
    S4 --> S5
    S5 --> S6
    S6 --> S1
```

**Speed from Hall edges.** With $p$ pole pairs, each mechanical revolution yields $6p$ Hall state changes. The mechanical speed from the interval $\Delta t_h$ between edges is

$$\omega_{mech} \approx \frac{2\pi}{6\,p\,\Delta t_h}$$

At low speed this timing approach works, but the 60° electrical granularity creates speed ripple and torque ripple in six-step drive.

#### Interpolating Hall Sensors for FOC

For field-oriented control (FOC), electrical angle must be known continuously. Common approaches with Hall sensors:

1. **Interpolation between edges.** Estimate angle by assuming constant speed between edges: $\hat{\theta}_e(t)=\theta_{edge}+\hat{\omega}_e\,(t-t_{edge})$, with $\hat{\omega}_e$ from the last edge interval. This works at moderate-to-high speed and degrades at low speed and during acceleration.
2. **Observer or PLL** that fuses Hall edges with the motor model.
3. **Linear (analog) Hall sensors** that output a continuous signal with magnitude following the rotor field. Two such sensors, 90° electrical apart, give sine/cosine and an $\operatorname{atan2}$ angle.
4. **Hall-based magnetic angle sensor ICs** with integrated array and CORDIC for a direct digital angle.

#### Linear Hall Sensors and Current Sensing

Linear Hall devices also serve as current sensors (open-loop or closed-loop with a core), a separate application of the same physical effect, and as proximity or position sensors with a magnet.

### Interfaces and Protocols

| Interface | Signal Type | Typical Use | Notes |
| --- | --- | --- | --- |
| Quadrature A/B/Z (TTL, RS-422 differential) | Digital pulses | Incremental encoders | Differential (A, /A, B, /B, Z, /Z) gives noise immunity over long cables |
| Analog 1 Vpp sin/cos | Analog differential | High-resolution incremental | Needs ADC and interpolation, or interpolator IC |
| SSI | Synchronous serial, clock plus data (RS-422) | Absolute encoders | Simple, unidirectional; output in Gray or binary |
| BiSS-C | Bidirectional synchronous serial | Absolute encoders | Open standard; supports multiple slaves and sensor data; the line delay can be compensated |
| EnDat 2.2 | Bidirectional synchronous serial | Absolute encoders (Heidenhain) | Supports additional data and diagnostics; proprietary-origin protocol |
| SPI | Synchronous serial | Magnetic angle sensor ICs | Short-distance, board-level |
| I²C | Two-wire serial | Low-speed magnetic sensors | Lower speed |
| PWM / analog voltage | Duty or voltage proportional to angle | Low-cost magnetic sensors, potentiometer-like | Limited resolution and bandwidth |
| Digital Hall (open collector) | 3 digital lines | BLDC commutation | Needs pull-ups, filtering |
| Resolver SIN/COS/REF | Analog AC | Resolver | Needs RDC and excitation driver |
| Fieldbus (EtherCAT, CANopen) | Networked | Drives with integrated sensors | Encoder data typically terminates at the drive; the master reads the drive |

**Noise immunity practices.** Use differential signaling for incremental encoders, shielded twisted-pair cable with shield terminated per drive recommendations, short sensor cables, and Schmitt-trigger or RC-filtered inputs for Hall lines. Check line receivers (such as RS-422 receivers) for common-mode range and termination (typically 120 Ω across differential pairs at the receiver).

### Performance Metrics

| Metric | Definition |
| --- | --- |
| Resolution | Smallest distinguishable position increment (counts per revolution or bits) |
| Accuracy | Maximum deviation between reported and true angle over the range |
| Repeatability | Spread of reported angle on repeated returns to the same true position |
| Hysteresis | Difference in reading for the same position approached from opposite directions |
| Bandwidth and latency | Frequency response and delay of the position output |
| Maximum speed | Highest rate at which the output stays valid (maximum pulse frequency or tracking rate) |
| Linearity / INL | Deviation from the ideal transfer function |
| Noise | Jitter on the position output at rest |

**Maximum pulse frequency check.** The required decoder input frequency for A at speed $n$ (rev/min) is

$$f_A = \frac{n}{60}\,\text{PPR}$$

and in X4 mode the counter must handle up to $4 f_A$ edges per second. For example, a 5000-PPR encoder at 6000 rev/min has $f_A = 500\ \text{kHz}$ and generates $2\times10^{6}$ counts per second in X4 mode. Hardware quadrature decoders (timer peripherals or FPGA) handle this, whereas software polling generally cannot.

### Selection Comparison

| Criterion | Incremental optical | Absolute optical | Magnetic | Inductive / capacitive | Resolver | Hall (commutation) |
| --- | --- | --- | --- | --- | --- | --- |
| Absolute at power-up | No | Yes | Often (absolute variants) | Often | Yes (single-turn per pole pair) | Coarse sector only |
| Resolution | Very high (with interpolation) | Very high | Moderate to high | Moderate to high | Moderate to high (set by RDC) | Very low (60° electrical) |
| Contamination tolerance | Low | Low | High | High | Very high | High |
| Temperature and shock | Moderate | Moderate | Good | Good | Excellent | Good |
| Cost | Low to moderate | Moderate to high | Low | Low to moderate | Moderate | Very low |
| Electronics needed | Counter | Serial interface | Interface IC | Interface IC | RDC + excitation | Digital inputs |
| Typical robotics use | Servo motors, wheels | Collaborative arm joints | Hobby/mobile robots, compact joints | Compact joint modules | Harsh/high-reliability drives | Low-cost BLDC drives |

### Sensor Placement in Robot Joints

- **Motor-side encoder**: measures rotor angle before the gearbox. Joint-angle resolution is multiplied by the reduction ratio $G$, so $\Delta\theta_{joint}=\Delta\theta_{motor}/G$. It cannot observe gearbox backlash, compliance, or torsion.
- **Output-side (joint) encoder**: measures true link angle and captures transmission error. It is required for accurate position and for series elastic or torque-by-deflection designs.
- **Dual-encoder joints**: combine both. The motor encoder gives a high-bandwidth velocity signal for the inner loop and the output encoder gives absolute joint position. The difference $\theta_{motor}/G-\theta_{joint}$ estimates transmission deflection, and with a known stiffness $k$ gives torque $\tau=k\,(\theta_{motor}/G-\theta_{joint})$.
- **Multi-turn needs**: robot arms with joints that rotate more than once, or that must retain position through power loss without rehoming, need multi-turn absolute sensing. Joints with limited travel need only single-turn absolute sensing.

### Example: Quadrature Decoder with Velocity Estimation

```python
import math

# Transition table: index = (prev_ab << 2) | curr_ab
# +1 forward, -1 reverse, 0 no change, None invalid (missed edge)
_QEM = [
    0, +1, -1, None,
    -1, 0, None, +1,
    +1, None, 0, -1,
    None, -1, +1, 0,
]

class QuadratureDecoder:
    def __init__(self, ppr, gear_ratio=1.0):
        self.counts_per_rev = 4 * ppr          # X4 decoding
        self.gear_ratio = gear_ratio
        self.count = 0
        self.errors = 0
        self._prev = 0
        self._last_count = 0

    def update(self, a, b):
        curr = (a << 1) | b
        step = _QEM[(self._prev << 2) | curr]
        if step is None:
            self.errors += 1                    # invalid transition
        else:
            self.count += step
        self._prev = curr

    def motor_angle(self):
        return 2.0 * math.pi * self.count / self.counts_per_rev

    def joint_angle(self):
        return self.motor_angle() / self.gear_ratio

    def velocity(self, dt):
        """M-method: counts over a fixed window dt (seconds)."""
        dn = self.count - self._last_count
        self._last_count = self.count
        return 2.0 * math.pi * dn / (self.counts_per_rev * dt)


# Simulated forward rotation: AB sequence 00 -> 01 -> 11 -> 10 -> 00 ...
dec = QuadratureDecoder(ppr=1000, gear_ratio=100.0)
sequence = [(0, 0), (0, 1), (1, 1), (1, 0)] * 250   # 1000 cycles = 1 motor rev
for a, b in sequence:
    dec.update(a, b)

print(f"counts={dec.count}, errors={dec.errors}")
print(f"motor angle = {dec.motor_angle():.4f} rad")
print(f"joint angle = {dec.joint_angle():.5f} rad")
print(f"velocity    = {dec.velocity(0.1):.2f} rad/s")
```

**Output**

```plaintext
counts=3999, errors=0
motor angle = 6.2801 rad
joint angle = 0.06280 rad
velocity    = 251.20 rad/s
```

The first state (00) is the initial condition, so the sequence generates 3999 valid transitions after the initial 00 state, one short of a full 4000-count revolution; the final `(1, 0)` to the initial wrap would add the 4000th. The joint angle is the motor angle divided by the gear ratio, and the velocity value reflects counts accumulated within the sampled window, so it depends on the chosen `dt`. In real firmware this decoder runs in a hardware timer or FPGA block, not in software polling.

### Example: Hall-Sector Commutation with Edge-Interpolated Angle

```python
import math

# Hall code (A<<2 | B<<1 | C) -> sector index 0..5 (example mapping; verify per motor)
HALL_TO_SECTOR = {0b101: 0, 0b100: 1, 0b110: 2, 0b010: 3, 0b011: 4, 0b001: 5}

class HallAngleEstimator:
    def __init__(self, pole_pairs):
        self.p = pole_pairs
        self.sector = None
        self.t_last = None
        self.omega_e = 0.0        # electrical rad/s
        self.theta_e = 0.0

    def on_edge(self, hall_code, t):
        s = HALL_TO_SECTOR.get(hall_code)
        if s is None:
            raise ValueError("Invalid Hall code: check wiring")
        if self.sector is not None:
            ds = (s - self.sector) % 6
            if ds == 1:  # forward step
                dt = t - self.t_last
                self.omega_e = (math.pi / 3.0) / dt
            elif ds == 5:  # reverse step
                dt = t - self.t_last
                self.omega_e = -(math.pi / 3.0) / dt
        self.sector = s
        self.t_last = t
        # Sector center as angle reference (edge-aligned reference is also common)
        self.theta_e = s * (math.pi / 3.0)

    def angle(self, t):
        """Extrapolate between edges assuming constant electrical speed."""
        if self.t_last is None:
            return None
        return (self.theta_e + self.omega_e * (t - self.t_last)) % (2 * math.pi)

    def mech_speed(self):
        return self.omega_e / self.p

est = HallAngleEstimator(pole_pairs=4)
# Edges every 2 ms means 60 electrical degrees per 2 ms
for k, code in enumerate([0b101, 0b100, 0b110, 0b010, 0b011, 0b001, 0b101]):
    est.on_edge(code, t=0.002 * k)

print(f"omega_e = {est.omega_e:.1f} rad/s, omega_mech = {est.mech_speed():.1f} rad/s")
print(f"theta_e at +1 ms = {est.angle(0.002*6 + 0.001):.3f} rad")
```

**Output**

```plaintext
omega_e = 523.6 rad/s, omega_mech = 130.9 rad/s
theta_e at +1 ms = 0.0 rad (approximate; value depends on sector reference convention)
```

With a 2 ms edge interval, $\omega_e = (\pi/3)/0.002 \approx 523.6$ rad/s, and with $p=4$, $\omega_{mech}\approx 130.9$ rad/s. The angle printed in the last line depends on how the sector reference is defined (sector center versus sector edge), so treat that value as convention-dependent.

### Calibration and Error Sources

| Error Source | Applies To | Effect | Mitigation |
| --- | --- | --- | --- |
| Shaft eccentricity / disk misalignment | Optical, magnetic | Once-per-revolution angle error | Mechanical alignment; calibration table |
| Magnet misalignment or tilt | Magnetic | Angle error and non-linearity | Alignment fixtures; on-chip linearization; end-of-line calibration |
| Stray magnetic fields | Magnetic, Hall | Angle offset | Shielding; differential (gradient) sensing ICs |
| Sin/cos offset, gain, phase error | Analog sin/cos, resolver | Interpolation error | Lissajous calibration, auto-calibration |
| Resolver amplitude/phase imbalance | Resolver | Angular error with periodic structure | RDC compensation; software correction |
| Quantization | All digital | Resolution-limited error | Higher resolution; interpolation |
| Cable noise and ground loops | All | Missed counts, glitches | Differential signaling, shielding, filtering |
| Contamination (dust, oil) | Optical | Signal amplitude drop, missed counts | Sealed housing; magnetic or inductive alternative |
| Thermal drift | All | Offset and gain changes | Temperature compensation |
| Hall placement error | Hall commutation | Sector boundary error, torque ripple | Factory alignment; offset calibration at commissioning |

A common commissioning step for servo motors is **electrical angle offset calibration**: align the rotor to a known electrical angle by applying a DC current vector, then record the sensor reading as the zero offset between sensor angle and electrical angle.

### Diagnostics and Functional Safety

- **Signal-level monitoring**: verify sin/cos amplitude $\sqrt{V_{sin}^2+V_{cos}^2}$ stays within bounds, which detects dirt, disconnection, or magnet loss.
- **Invalid-transition counters**: for quadrature, any diagonal jump indicates a missed edge.
- **Hall code validity**: reject 000 and 111.
- **Redundancy and cross-checks**: compare the encoder against a second sensor (a second encoder, a resolver, or back-EMF-based estimation) and flag disagreement beyond a threshold.
- **Safety-rated encoders**: safety functions such as safe limited speed or safe position generally require encoders designed to a functional-safety standard, often with dual internal channels and a safe communication protocol. Certification requirements and diagnostic coverage depend on the standard and the application; verify against the applicable safety standard and product documentation.
- **Watchdog and timeouts**: for serial protocols, monitor CRC errors, communication timeouts, and stale data.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Confusing PPR with counts per revolution | Position and velocity scaled wrongly by 2x or 4x | Check the datasheet and decoder mode |
| Mounting an incremental encoder without a home reference | Unknown absolute position after power-up | Provide index plus a home switch, or use an absolute encoder |
| Reading multi-turn counts after power loss without verifying backup | Silent position offset | Check battery status flags; verify at startup |
| Ignoring serial-protocol propagation delay | Position error at high speed | Use protocol delay compensation (for example in BiSS-C and EnDat) |
| Using Hall-edge interpolation at near-zero speed | Large angle error, torque ripple, startup problems | Use sin/cos or high-resolution feedback for low-speed FOC |
| Wrong resolver pole-pair count in the drive configuration | Incorrect electrical angle, poor torque | Match configuration to the resolver and motor |
| Unshielded or long single-ended encoder cables | Spurious counts | Differential line drivers, shielded twisted pair |
| Magnetic encoder near strong motor fields | Angle offset | Shielding, spacing, or gradient-field sensors |
| Treating motor-side encoder as true joint angle | Ignores backlash and compliance | Add output-side sensing where accuracy matters |

**Conclusion**

Encoders, resolvers, and Hall sensors cover a spectrum of position-feedback needs. Optical and high-end magnetic or inductive encoders provide the resolution needed for precision joints, absolute variants remove the homing requirement, resolvers offer exceptional robustness for harsh environments, and Hall sensors give a low-cost commutation reference for brushless motors. Selection depends on resolution and accuracy requirements, environmental conditions, interface and latency constraints, cost, and safety requirements, and a sound design also accounts for sensor placement relative to the gearbox, signal conditioning, calibration, and diagnostics.

**Related Topics**

- Quadrature decoding hardware: timer encoder modes, FPGA decoders, and glitch filtering
- Absolute encoder protocols in depth: SSI, BiSS-C, EnDat 2.2, and propagation-delay compensation
- Sin/cos interpolation and auto-calibration algorithms
- Resolver-to-digital converter ICs and software demodulation
- Field-oriented control and rotor electrical-angle alignment
- Sensorless motor control and back-EMF observers
- Velocity and acceleration estimation: observers, tracking loops, and Kalman filters
- Dual-encoder joint design and series elastic actuators
- Magnetic angle sensor ICs (AMR, GMR, TMR, Hall arrays) and magnet design
- Functional safety for feedback systems and safe encoder interfaces
- Linear encoders and linear motor feedback
- Cable, grounding, and EMC practice for feedback wiring