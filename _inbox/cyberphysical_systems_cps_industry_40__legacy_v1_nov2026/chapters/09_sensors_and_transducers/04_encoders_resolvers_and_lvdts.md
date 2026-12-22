## Encoders, Resolvers, and LVDTs


### Overview

Encoders, resolvers, and Linear Variable Differential Transformers (LVDTs) are the workhorse **position and motion feedback transducers** of Cyber-Physical Systems (CPS) and Industry 4.0. They convert mechanical position (angular or linear) into electrical signals that drives, motion controllers, PLCs, and robots use to close position, velocity, and commutation loops.

- **Encoders** produce digital (pulse or serial) representations of position using optical, magnetic, capacitive, or inductive scanning of a coded scale.
- **Resolvers** are rotary electromagnetic transformers whose analog outputs encode shaft angle as sine and cosine amplitude envelopes.
- **LVDTs** (and their rotary counterpart, **RVDTs**) are differential transformers that convert the displacement of a magnetic core into an AC voltage whose amplitude and phase indicate position.

Each technology trades off resolution, accuracy, ruggedness, cost, interface complexity, and functional-safety suitability. Selecting among them is a system-level decision affecting control bandwidth, diagnostics, and cybersecurity of the feedback path.

**Key Points**

- **Incremental** sensors report *changes* in position and need homing; **absolute** sensors report position immediately at power-up.
- Resolvers and LVDTs are analog, inherently absolute (within one revolution or the stroke), and highly robust to temperature, shock, and contamination.
- Encoder resolution is limited by scale and interpolation quality; accuracy is limited by scale errors, eccentricity, and mounting, and is generally *not* equal to resolution.
- The signal chain (excitation, conditioning, converter, interface, cabling) often dominates real-world performance.
- Datasheet values apply under reference conditions; actual behavior varies with temperature, installation, supply, EMI, and aging.

---

### Comparison at a Glance

| Feature | Optical Encoder | Magnetic Encoder | Inductive Encoder | Resolver | LVDT / RVDT |
| --- | --- | --- | --- | --- | --- |
| Motion type | Rotary or linear | Rotary or linear | Rotary or linear | Rotary | Linear (RVDT: limited rotary) |
| Output | Digital | Digital or analog | Digital | Analog (sin/cos envelopes) | Analog (AC, or DC if conditioned) |
| Absolute capability | Yes (absolute variants) | Yes | Yes | Yes (single turn) | Yes (within stroke) |
| Typical resolution | Very high | Moderate to high | High | Depends on RDC (commonly 10 to 16 bits) | Effectively infinite (noise limited) |
| Robustness (shock, dirt, temperature) | Moderate; sealing needed | Good | Very good | Excellent | Excellent |
| Contact between moving parts | None | None | None | None (brushless types) | None (core floats in bore) |
| Relative cost | Medium to high | Low to medium | Medium | Medium | Medium to high |
| Typical uses | Servo, robots, machine tools | Compact drives, automotive, valves | Servo, harsh industrial | Aerospace, traction, harsh servo | Hydraulics, test rigs, aerospace, gauging |

Values above are representative orders of magnitude; consult manufacturer datasheets for specific models.

---

## Part I: Encoders

### Classification

```mermaid
flowchart TD
    A[Encoders] --> B[By motion]
    A --> C[By output type]
    A --> D[By sensing principle]
    B --> B1[Rotary]
    B --> B2[Linear]
    C --> C1[Incremental]
    C --> C2[Absolute single-turn]
    C --> C3[Absolute multi-turn]
    D --> D1[Optical]
    D --> D2[Magnetic]
    D --> D3[Inductive]
    D --> D4[Capacitive]
```

### Incremental Encoders

An incremental encoder emits pulses as the shaft rotates. A disk with a radial pattern of transparent and opaque segments (optical type) interrupts a light path between an LED and photodetectors.

**Signals**

- **A and B channels**: square waves in **quadrature** (90 electrical degrees apart). The leading channel indicates direction.
- **Z (index/reference) channel**: one pulse per revolution, used for homing.
- Many devices also supply inverted complements ($\bar{A}$, $\bar{B}$, $\bar{Z}$) for differential transmission.

```mermaid
sequenceDiagram
    participant Disk as Rotating scale
    participant Det as Photodetectors
    participant Cond as Comparators
    participant Dec as Decoder / counter
    Disk->>Det: Light modulated by pattern
    Det->>Cond: Sine-like analog signals (A, B)
    Cond->>Dec: Square-wave A, B, Z
    Dec->>Dec: Direction from phase lead, position from count
```

**Resolution and decoding**

$$\text{Counts per revolution (CPR)} = k \times PPR, \quad k \in \{1, 2, 4\}$$

where $PPR$ is pulses per revolution per channel and $k = 4$ for full quadrature (x4) decoding.

$$\Delta\theta = \frac{360^\circ}{4 \times PPR}$$

**Example**

A 2048 PPR encoder with x4 decoding gives $4 \times 2048 = 8192$ counts per revolution, so $\Delta\theta = 360/8192 \approx 0.044^\circ$. On a 10 mm-pitch ballscrew the linear resolution is $10\ \text{mm} / 8192 \approx 1.22\ \mu\text{m}$ per count, ignoring backlash and screw error.

**Speed estimation**

Two common methods:

- **Frequency (M) method**: count pulses over a fixed gate time $T_g$:

$$\omega \approx \frac{2\pi \, \Delta N}{CPR \cdot T_g}$$

Better at high speed; resolution degrades at low speed.

- **Period (T) method**: measure time between consecutive counts using a high-frequency timer:

$$\omega \approx \frac{2\pi}{CPR \cdot \Delta t}$$

Better at low speed; noisy at high speed. Many drives use a combined (M/T) method.

**Limitations**

- Position is lost on power failure or missed counts; a homing routine is required.
- Bounded by maximum input frequency of the counter and the encoder's output frequency rating.
- Single-ended long cable runs are noise-prone; use differential line drivers.

### Absolute Encoders

An absolute encoder outputs a unique code word for each position.

- **Single-turn**: unique over 0 to 360 degrees.
- **Multi-turn**: adds a revolution count using gear trains or non-volatile electronic counting (battery-backed or energy-harvesting, e.g., Wiegand-based).

$$N_{positions} = 2^{n}, \qquad \text{Resolution} = \frac{360^\circ}{2^{n}}$$

A 17-bit single-turn encoder resolves $360^\circ/131072 \approx 0.00275^\circ$. A 12-bit multi-turn counter adds $2^{12} = 4096$ revolutions of range.

**Gray code**

Parallel-output absolute encoders often use Gray code, in which only one bit changes between adjacent positions, preventing large read errors at transitions.

Binary-to-Gray and Gray-to-binary conversions:

```python
def binary_to_gray(b: int) -> int:
    return b ^ (b >> 1)

def gray_to_binary(g: int) -> int:
    b = 0
    while g:
        b ^= g
        g >>= 1
    return b

# Verify round trip and adjacency property for a 4-bit code
codes = [binary_to_gray(i) for i in range(16)]
adjacent_ok = all(bin(codes[i] ^ codes[i + 1]).count("1") == 1 for i in range(15))
roundtrip_ok = all(gray_to_binary(binary_to_gray(i)) == i for i in range(16))
print(codes)
print("Adjacent codes differ by one bit:", adjacent_ok)
print("Round trip OK:", roundtrip_ok)
```

**Output**

```text
[0, 1, 3, 2, 6, 7, 5, 4, 12, 13, 15, 14, 10, 11, 9, 8]
Adjacent codes differ by one bit: True
Round trip OK: True
```

### Sensing Principles

| Principle | How It Works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Optical (transmissive/reflective)** | Light passes through or reflects from a patterned disk or glass/steel scale onto photodetectors | Highest resolution and accuracy | Contamination, shock, and condensation sensitivity; sealing needed |
| **Magnetic** | Hall or magnetoresistive (AMR/GMR/TMR) sensors read a magnetized ring or a diametrically magnetized magnet | Compact, tolerant to dirt and vibration, low cost | Sensitive to stray fields; lower accuracy than optical in general |
| **Inductive** | Coils read patterns in a conductive scale via eddy-current coupling | Robust, tolerant to oil and dust | Requires precise ASIC signal processing |
| **Capacitive** | Detects capacitance variation across a patterned rotor | Compact, low power | Sensitive to contamination and humidity |

### Signal Interpolation

Optical encoders generate near-sinusoidal analog signals $A = \sin\theta_e$, $B = \cos\theta_e$ within each grating period. Interpolation electronics (or a drive-side **sin/cos interface**) compute the fine angle:

$$\theta_e = \operatorname{atan2}(A, B)$$

The number of resolvable steps per grating period is set by the ADC resolution and signal quality. Common error sources:

- **Offset error** in A or B (shifts the Lissajous circle).
- **Gain mismatch** between A and B (ellipse rather than circle).
- **Phase error** (non-90-degree separation).
- **Harmonic distortion** and noise.

These appear as a periodic **interpolation error** once per grating period. Drives can correct them by estimating offset, gain, and phase from the Lissajous figure.

**Example: Sin/cos angle computation with amplitude check**

```python
import numpy as np

def sincos_angle(a, b, min_amp=0.5, max_amp=1.5):
    """Return electrical angle (rad) and a validity flag from sin/cos samples."""
    amp = np.hypot(a, b)                    # should be ~constant (Lissajous radius)
    valid = (min_amp <= amp <= max_amp)     # simple plausibility check
    theta = np.arctan2(a, b) % (2 * np.pi)
    return theta, valid, amp

# Simulated clean sample at 30 degrees, then a faulty (attenuated) sample
theta, ok, amp = sincos_angle(np.sin(np.radians(30)), np.cos(np.radians(30)))
print(f"angle = {np.degrees(theta):.2f} deg, valid = {ok}, radius = {amp:.2f}")

theta, ok, amp = sincos_angle(0.05, 0.08)
print(f"faulty sample -> valid = {ok}, radius = {amp:.2f}")
```

**Output**

```text
angle = 30.00 deg, valid = True, radius = 1.00
faulty sample -> valid = False, radius = 0.09
```

The Lissajous radius check is a common low-cost diagnostic for detecting cable breaks, contamination, or LED aging. Thresholds must come from the device datasheet.

### Interfaces and Protocols

| Interface | Type | Notes |
| --- | --- | --- |
| **TTL / HTL, RS-422 line driver** | Incremental (A, B, Z) | Differential RS-422 recommended for noise immunity and length; HTL for higher-voltage industrial environments |
| **Sin/cos 1 Vpp** | Analog incremental | High interpolation potential; common on servo drives |
| **SSI** | Synchronous serial absolute | Clock from master, data from encoder; simple, unidirectional |
| **BiSS-C** | Open-standard bidirectional serial | Fast, CRC protection, supports sensor data and multi-device chains |
| **EnDat 2.2** | Bidirectional serial (Heidenhain) | Position plus diagnostics and parameter access |
| **HIPERFACE / HIPERFACE DSL** | Serial (SICK); DSL runs over two wires | DSL integrates feedback in the motor cable |
| **SPI / I²C** | Chip-level serial | Typical for magnetic encoder ICs |
| **IO-Link** | Point-to-point digital | Parameterization and diagnostics for smaller sensors |
| **CANopen, PROFINET, EtherCAT, EtherNet/IP** | Fieldbus absolute encoders | Network-attached; cyclic position data, some with safety profiles |
| **Safety over fieldbus (e.g., PROFIsafe, CIP Safety, FSoE)** | Safe transmission of position | For SIL/PL-rated position monitoring |

Serial protocols typically provide **CRC** or other data integrity checks; effective cable length depends on clock rate and cable quality.

### Accuracy, Resolution, and Error Sources

Resolution states how finely the electronics subdivide position; **accuracy** states how close the reported position is to the true one. A 23-bit encoder does not necessarily achieve 23-bit accuracy.

| Error Source | Effect | Mitigation |
| --- | --- | --- |
| Graduation (scale) error | Long-period positional error | Higher-grade scale, calibration or compensation table |
| Interpolation error | Periodic error within each grating period | Signal correction, higher-quality electronics |
| Eccentricity / bearing runout | Once-per-revolution error | Bearingless (with proper mounting) or high-quality coupling, dual-head reading |
| Mounting and coupling misalignment | Position and speed ripple | Flexible couplings, torque-free installation, follow mounting tolerances |
| Torsional wind-up and backlash | Motor-side vs. load-side mismatch | Load-side (dual-loop) feedback |
| Temperature | Scale and electronics drift | Low-expansion scales, compensation |
| EMI and ground loops | Miscounts, corrupted frames | Differential signaling, shielding, correct grounding |
| Contamination or condensation | Signal amplitude loss | Sealed housings, air purge, robust technologies (magnetic/inductive) |

Accuracy is often specified as a **system accuracy** in arc-seconds or micrometers per unit length; interpretation varies between vendors.

### Encoder Selection Considerations

- Required resolution, accuracy, and control bandwidth (latency of the serial protocol matters).
- Absolute vs. incremental; single-turn vs. multi-turn; behavior on power loss.
- Mechanical form: shaft, hollow shaft, bearingless (modular), housed linear scale.
- Environment: temperature, IP rating, shock, vibration, fluids.
- Interface compatibility with the drive or controller.
- Functional safety (see below) and diagnostic needs.
- Cost, availability, and long-term supply.

---

## Part II: Resolvers

### Construction and Principle

A **resolver** is a rotary transformer with a rotor winding and two stator windings positioned 90 mechanical degrees apart (for a single-speed unit). The rotor is excited with a high-frequency AC reference (typically several kHz to about 10 kHz). The stator outputs are amplitude-modulated by the sine and cosine of the shaft angle.

$$V_{ref}(t) = V_0 \sin(\omega_c t)$$



$$V_{sin}(t) = K\,V_0 \sin(\omega_c t)\,\sin\theta$$



$$V_{cos}(t) = K\,V_0 \sin(\omega_c t)\,\cos\theta$$

where $K$ is the transformation ratio (commonly around 0.5 for many units, model dependent) and $\theta$ is the mechanical angle.

**Brushless resolvers** replace brushes and slip rings with a **rotary transformer** that couples excitation to the rotor, giving very long life and high ruggedness. Variants:

- **Single-speed** (1X): one electrical cycle per mechanical revolution; inherently absolute over 360 degrees.
- **Multi-speed** (nX, pole pairs $p$): electrical angle $\theta_e = p\,\theta_m$. Increases accuracy and resolution but introduces $p$-fold ambiguity within one turn unless combined with a coarse channel (**dual-speed** resolvers).
- **Variable-reluctance (VR) resolvers**: excitation and output windings on the stator; the rotor is a shaped ferromagnetic lobe, with no windings, which is simple and robust.

```mermaid
flowchart LR
    A[Reference oscillator] --> B[Rotor winding]
    B --> C[Stator winding 1: sin output]
    B --> D[Stator winding 2: cos output]
    E[Shaft angle theta] -. modulates coupling .-> C
    E -. modulates coupling .-> D
    C --> F[Resolver-to-digital converter RDC]
    D --> F
    A --> F
    F --> G[Digital angle and velocity output]
```

### Resolver-to-Digital Conversion

An **RDC** (resolver-to-digital converter) typically implements a **type-II tracking loop** to estimate the angle $\phi$ such that $\phi \to \theta$.

The RDC forms the error signal:

$$\varepsilon \propto V_0 \sin(\omega_c t)\,\big[\sin\theta\cos\phi - \cos\theta\sin\phi\big] = V_0 \sin(\omega_c t)\,\sin(\theta - \phi)$$

After demodulation with the reference and integration, the loop drives $\varepsilon \to 0$, so $\phi \to \theta$. For small errors, $\sin(\theta - \phi) \approx \theta - \phi$, giving a linear tracking loop.

Features of typical RDCs:

- Selectable resolution (commonly 10, 12, 14, or 16 bits); higher resolution reduces maximum tracking rate and bandwidth.
- Angle plus **velocity output** derived from the loop integrator without differentiation noise.
- Built-in **fault detection**: loss of signal, degradation of signal (amplitude of $\sqrt{V_{sin}^2 + V_{cos}^2}$), and loss of tracking.
- Phase compensation to accommodate the resolver's transformer phase shift between reference and output.

Alternatively, **software (direct sampling) demodulation**: synchronously sample $V_{sin}$ and $V_{cos}$ at the envelope peaks of the carrier, then compute:

$$\theta = \operatorname{atan2}(V_{sin,peak}, V_{cos,peak})$$

A tracking observer (phase-locked loop style) can be used afterward to filter noise and obtain speed.

**Example: Software resolver angle and tracking observer**

```python
import numpy as np

def resolver_track(theta_true, fs=20000, fc=5000, k=0.5, v0=1.0,
                   wn=2 * np.pi * 200, zeta=0.9):
    """Peak-sample demodulation followed by a type-II tracking observer."""
    dt = 1.0 / fs
    t = np.arange(len(theta_true)) * dt
    carrier = np.sin(2 * np.pi * fc * t)
    vs = k * v0 * carrier * np.sin(theta_true)
    vc = k * v0 * carrier * np.cos(theta_true)

    # Demodulate: multiply by reference sign (assumes synchronous sampling near carrier peaks)
    ref_sign = np.sign(carrier)
    ref_sign[ref_sign == 0] = 1.0
    ds, dc = vs * ref_sign, vc * ref_sign      # ~ k*v0*|carrier| * sin/cos(theta)

    # Tracking observer: error = ds*cos(phi) - dc*sin(phi) ~ amp * sin(theta - phi)
    phi, omega = 0.0, 0.0
    est = np.zeros_like(theta_true)
    kp, ki = 2 * zeta * wn, wn ** 2
    for i in range(len(theta_true)):
        err = ds[i] * np.cos(phi) - dc[i] * np.sin(phi)
        err /= max(np.hypot(ds[i], dc[i]), 1e-9)   # normalize to remove amplitude dependence
        omega += ki * err * dt
        phi += (omega + kp * err) * dt
        est[i] = phi
    return est

t = np.arange(0, 0.2, 1 / 20000)
theta = 2 * np.pi * 10 * t                        # 10 rev/s shaft rotation
est = resolver_track(theta)
err = (est[-2000:] - theta[-2000:] + np.pi) % (2 * np.pi) - np.pi
print(f"Max tracking error over last 0.1 s: {np.degrees(np.max(np.abs(err))):.3f} deg")
```

**Output**

The observer converges after a short transient and tracks the constant-speed ramp with a small residual error. The exact value depends on loop gains, sampling instants, and noise; this example is illustrative, not a production RDC design.

### Resolver Characteristics

- **Accuracy**: often specified in arc-minutes (single-speed typically several arc-minutes; multi-speed units can achieve much better). Accuracy depends on winding symmetry, quadrature error, and RDC quality.
- **Ruggedness**: no optics or electronics on the rotor; tolerates high temperature (well above typical encoder limits), shock, vibration, and contamination.
- **Cable length**: analog signals with modest amplitude are susceptible to noise pickup; twisted-shielded cables and RDC placement near the drive are typical.
- **Excitation**: frequency and amplitude must match the resolver's design; mismatched excitation causes phase and amplitude errors.
- **Common error sources**: quadrature (non-90 degrees) error, amplitude imbalance between sin and cos windings, residual voltage, and phase shift.

### Applications

- Traction and industrial servo motors, particularly in hot or contaminated environments.
- Aerospace actuators, turbine controls, and military platforms.
- Electric vehicle motor control, where reliability under thermal and vibration stress is important.

---

## Part III: LVDTs and RVDTs

### Construction and Principle

An **LVDT** consists of:

- One **primary coil** driven with AC excitation (typically 1 to 10 kHz, and often 1 to 10 V RMS).
- Two **secondary coils** wound symmetrically on either side of the primary, connected in **series opposition**.
- A movable **ferromagnetic core** (armature) that slides inside the bore without touching the coils.

The core position determines how strongly the primary couples to each secondary.

$$V_{out} = V_{S1} - V_{S2}$$

- At the **null position**, $V_{S1} = V_{S2}$ and the ideal differential output is zero.
- Displacing the core in one direction increases $V_{S1}$ and decreases $V_{S2}$; the output amplitude grows approximately linearly with displacement within the linear range.
- Displacing in the opposite direction produces an output of similar amplitude but **180 degrees out of phase** with the excitation, so **phase** carries the **direction**.

$$V_{out}(t) \approx S_{L}\,V_{exc}\,x\,\sin(\omega t + \varphi_x), \qquad \varphi_x \in \{0^\circ, 180^\circ\}\ \text{(sign of } x)$$

where $S_L$ is the LVDT sensitivity, commonly quoted in mV per volt of excitation per unit displacement (for example mV/V/mm).

```mermaid
flowchart LR
    A[AC excitation oscillator] --> B[Primary coil]
    B --> C[Secondary S1]
    B --> D[Secondary S2]
    E[Ferromagnetic core position x] -. sets coupling .-> C
    E -. sets coupling .-> D
    C --> F[Series-opposition sum V1 minus V2]
    D --> F
    F --> G[Phase-sensitive demodulator]
    A --> G
    G --> H[Low-pass filter]
    H --> I[DC output: sign = direction, magnitude = displacement]
```

**Ratiometric operation**

A widely used technique computes the ratio of the difference to the sum of secondary amplitudes:

$$R = \frac{V_{S1} - V_{S2}}{V_{S1} + V_{S2}}$$

This ratio is largely insensitive to excitation amplitude drift and to some temperature effects, improving stability compared to a simple difference.

### Key Characteristics

| Property | Description |
| --- | --- |
| **Linear range** | The stroke over which output is linear within a stated tolerance (from sub-millimeter to several hundred millimeters depending on model) |
| **Linearity** | Commonly stated as a percentage of full-scale output; short-stroke units often reach better than 0.25 % FS |
| **Sensitivity** | mV/V/mm (or mV/V/inch) |
| **Resolution** | Theoretically infinite (analog); practically limited by conditioning electronics noise and ADC |
| **Null point** | Position of near-zero output; residual null voltage remains due to harmonics and winding asymmetry |
| **Frequency response** | Limited by excitation frequency; a common rule of thumb is that the useful measurement bandwidth is at most around one-tenth of the carrier frequency (depends on demodulator design) |
| **Life** | Effectively unlimited mechanical life since the core does not contact the coils |
| **Environmental** | Available for high temperature, high pressure, radiation, and submersion |

### Signal Conditioning

**AC-LVDT** requires an external oscillator, demodulator, and filter. **DC-LVDT** integrates the electronics and provides a DC voltage or 4–20 mA output directly from a DC supply.

Typical conditioning chain:

1. Sine-wave oscillator (stable frequency and amplitude).
2. Excitation driver.
3. Synchronous (phase-sensitive) demodulator using the excitation as the reference.
4. Low-pass filter.
5. Scaling and offset stage, with optional linearization.
6. ADC or current-loop output.

Dedicated conditioner ICs (for example, families from Analog Devices such as the AD698 or AD598 class; verify current availability) integrate these functions.

**Example: Digital synchronous demodulation of an LVDT**

```python
import numpy as np

fs, fc = 100_000, 5_000                    # sample rate, carrier frequency (Hz)
t = np.arange(0, 0.02, 1 / fs)             # 20 ms = 100 carrier cycles
ref = np.sin(2 * np.pi * fc * t)

def lvdt_output(x_mm, sens_mv_per_v_per_mm=100.0, v_exc=3.0, phase_deg=5.0):
    """Simulated differential secondary voltage (V) for core position x_mm."""
    amp = sens_mv_per_v_per_mm * 1e-3 * v_exc * abs(x_mm)   # volts
    sign = 1.0 if x_mm >= 0 else -1.0
    return sign * amp * np.sin(2 * np.pi * fc * t + np.radians(phase_deg))

def demodulate(v, ref, phase_comp_deg=5.0):
    """Synchronous demodulation with phase compensation and averaging."""
    ref_c = np.sin(2 * np.pi * fc * t + np.radians(phase_comp_deg))
    return 2 * np.mean(v * ref_c)          # recovers signed amplitude

for x in (-4.0, 0.0, 4.0):
    v = lvdt_output(x) + np.random.normal(0, 0.002, t.size)   # add measurement noise
    a = demodulate(v, ref)
    x_est = a / (100.0e-3 * 3.0)
    print(f"true x = {x:+.2f} mm -> estimated x = {x_est:+.3f} mm")
```

**Output**

```text
true x = -4.00 mm -> estimated x = -4.00 mm  (approximately; small noise-dependent deviation)
true x = +0.00 mm -> estimated x = +0.00 mm  (approximately)
true x = +4.00 mm -> estimated x = +4.00 mm  (approximately)
```

Because the example adds random noise, printed digits will vary from run to run. Synchronous demodulation rejects noise that is uncorrelated with the carrier, which is why phase-sensitive detection is standard.

**Worked calculation**

An LVDT has sensitivity 100 mV/V/mm and is excited at 3 V RMS.

$$V_{out} = 100\ \text{mV/V/mm} \times 3\ \text{V} \times x = 300\ \text{mV/mm} \times x$$

At $x = +4$ mm, the output is about 1.2 V RMS in phase with the excitation; at $x = -4$ mm, about 1.2 V RMS 180 degrees out of phase.

### RVDT

The **Rotary Variable Differential Transformer** applies the same principle to angular displacement using a shaped rotor core.

- Linear range is typically limited to roughly plus/minus 30 to 45 degrees for good linearity (model dependent).
- Common in aerospace control surfaces, valve positioning, and other limited-rotation applications.
- Continuous rotation applications generally use resolvers or encoders instead.

### LVDT Error Sources

| Source | Effect | Mitigation |
| --- | --- | --- |
| Excitation amplitude or frequency drift | Gain error | Ratiometric conditioning, regulated oscillator |
| Temperature (coil resistance, permeability) | Sensitivity and null drift | Compensation, high-frequency excitation, ratiometric detection |
| Core off-axis, tilt, or wobble | Nonlinearity, noise | Rigid guide, alignment, non-magnetic guide rod |
| Cable capacitance and length | Phase shift, amplitude loss | Short cables, conditioner near sensor, phase compensation |
| Stray magnetic fields, ferromagnetic material nearby | Offset, gain change | Magnetic shielding (mu-metal), keep steel away from the bore |
| Residual null voltage | Offset at null | Trim, null adjustment, digital correction |
| Mechanical coupling stiffness | Lag, hysteresis-like behavior | Rigid coupling, spring-loaded tip where appropriate |

### Applications

- Hydraulic and pneumatic cylinder feedback, valve spool position.
- Injection molding, press, and rolling-mill gap control.
- Test and material-testing machines (strain and displacement).
- Aerospace actuation and engine controls.
- Gauging and metrology probes.

---

## Comparative Analysis and Selection

### Engineering Trade-offs

```mermaid
flowchart TD
    A[Need position feedback] --> B{Linear or rotary?}
    B -->|Linear short stroke, extreme ruggedness| L1[LVDT]
    B -->|Linear long stroke, high precision| L2[Linear encoder scale]
    B -->|Rotary| C{Environment harsh?<br/>High temperature, shock, contamination}
    C -->|Yes| D[Resolver or inductive / magnetic encoder]
    C -->|No| E{Highest resolution and accuracy needed?}
    E -->|Yes| F[Optical absolute encoder<br/>serial interface]
    E -->|No, cost sensitive| G[Magnetic encoder or incremental optical]
    D --> H{Functional safety required?}
    F --> H
    G --> H
    H -->|Yes| I[Safety-rated feedback<br/>dual channel or certified encoder or resolver]
```

| Criterion | Guidance |
| --- | --- |
| Highest resolution and accuracy in clean conditions | Optical encoders |
| Extreme temperature, shock, contamination | Resolvers, inductive or magnetic encoders, LVDTs |
| Simplest robust analog absolute angle | Resolver |
| Linear stroke with frictionless sensing | LVDT |
| Digital integration and diagnostics | Absolute encoders with BiSS-C, EnDat, or fieldbus interface |
| Low cost, compact | Magnetic encoders |
| Long linear travel (meters) | Linear scales, magnetostrictive sensors |
| Safety-rated speed or position | Certified safe encoders or dual-channel resolvers with safety evaluation |

---

## Functional Safety and Diagnostics

Feedback devices are frequently part of **safety functions** (safe speed, safe position, safe direction). Standards commonly referenced include IEC 61800-5-2 (safety functions of power drive systems), IEC 61508, and ISO 13849.

**Design measures used in safety-rated feedback**

- **Redundancy**: two independent channels (e.g., dual optical tracks, or sin/cos plus an independent absolute channel) with continuous cross-comparison.
- **Diagnostics**: amplitude monitoring of sin/cos signals, CRC on serial frames, plausibility between incremental and absolute channels, supply and temperature monitoring.
- **Fault exclusion**: certain mechanical faults (shaft or coupling loosening) may be excluded from analysis only if the mounting meets specified requirements. Standards define the conditions, and they must be followed exactly.
- **Safe communication**: safety-certified protocols (for example, functional-safety serial encoder profiles or PROFIsafe-style layers) with sequence counters, time-outs, and CRC.

Safety integrity claims (SIL or PL) depend on the specific device certification, architecture, diagnostic coverage, and proof-test interval; they cannot be inferred from the sensor technology alone.

---

## Industry 4.0 Integration

- **Smart feedback devices** provide **electronic data sheets** (motor and encoder identification, calibration data) that drives read automatically, reducing commissioning effort.
- **Condition monitoring**: encoders and resolvers supply temperature, signal-quality metrics, and operating-hour counters over the same serial channel for predictive maintenance.
- **Digital twins**: measured position and velocity update kinematic models; sensor latency and quantization should be modeled to avoid twin drift.
- **Deterministic industrial Ethernet** (EtherCAT, PROFINET IRT) carries cyclic position data with defined latency and jitter for synchronized multi-axis motion.
- **Cybersecurity**: network-attached encoders and IO-Link devices expand the attack surface; use segmentation, authenticated firmware updates, and access control where supported by the product.
- **Time synchronization**: consistent timestamps across axes (e.g., through distributed clocks) are essential for multi-axis coordination and data analytics.

```mermaid
flowchart LR
    A[Encoder / Resolver / LVDT] --> B[Drive or signal conditioner]
    B --> C[Motion controller / PLC]
    C --> D[Edge gateway<br/>OPC UA, MQTT]
    D --> E[Digital twin and analytics]
    C --> F[Actuator / motor]
    F -. motion .-> A
    B -. diagnostics and data sheet .-> D
```

---

## Installation, Commissioning, and Maintenance

- **Mounting**: respect axial and radial runout limits, use recommended couplings, avoid over-constraining shafts.
- **Cabling**: use twisted-pair shielded cable, terminate shields per manufacturer guidance (typically 360-degree termination at the drive), separate from power cables.
- **Grounding**: avoid ground loops; verify isolation requirements of the encoder interface.
- **Commutation alignment**: for permanent-magnet synchronous motors, perform electrical zero (commutation offset) alignment between the feedback device and the rotor magnetic axis, and store the result.
- **Homing**: for incremental devices, define reference-mark or limit-based homing; verify repeatability.
- **Multi-turn devices**: verify that backup or energy-harvesting supplies are healthy; plan for position re-establishment after service.
- **Verification**: compare against a reference (laser interferometer, rotary calibrator) for critical axes; log calibration data and interval.
- **Predictive maintenance**: watch trends in signal amplitude, noise, error counters, and temperature.

---

## Common Pitfalls

- Confusing **resolution** with **accuracy** for encoders and RDCs.
- Using incremental feedback where homing after power loss is unacceptable.
- Neglecting **motor-side vs. load-side** measurement differences (backlash, compliance).
- Running single-ended encoder signals over long or noisy cables.
- Mismatching resolver excitation frequency or transformation ratio with the RDC.
- Ignoring RDC **tracking-rate limits** at high resolution and high speed.
- Placing ferromagnetic material or strong fields near LVDT bores or magnetic encoders.
- Assuming an encoder is safety-rated without certification and correct installation.
- Omitting phase compensation for long cables in LVDT and resolver systems.
- Forgetting to re-establish commutation offset after replacing a feedback device or motor.
- Overlooking latency of serial absolute protocols in high-bandwidth servo loops.

**Conclusion**

Encoders, resolvers, and LVDTs address the same fundamental problem, converting mechanical position into usable electrical information, with distinct engineering trade-offs. Encoders offer very high resolution and flexible digital interfaces; resolvers provide analog absolute angle with exceptional environmental robustness; LVDTs deliver frictionless, effectively infinite-resolution linear displacement sensing. Correct selection depends on the required accuracy, environmental conditions, interface architecture, functional-safety needs, and integration with drives, controllers, and Industry 4.0 data infrastructure. A rigorous approach considers the complete measurement chain (sensing element, excitation, conditioning, conversion, communication, and mounting) rather than the sensor element alone.

**Related Topics**

- Position, displacement, and proximity sensors
- Sensor static and dynamic characteristics
- Resolver-to-digital converter design and tracking-loop theory
- Serial encoder protocols (SSI, BiSS-C, EnDat, HIPERFACE DSL)
- Servo drive control loops and dual-loop feedback
- Commutation and field-oriented control of PMSMs
- Functional safety for motion feedback (IEC 61800-5-2, ISO 13849)
- Signal conditioning, filtering, and noise mitigation
- Magnetostrictive and magnetic linear position sensors
- Calibration and uncertainty of position measurement