## Radar and Ultrasonic Sensing


### Scope and Conventions

This reference covers two non-optical ranging families used in robotics and automation: radar (radio-frequency electromagnetic ranging, typically 24, 60, 77-81 GHz) and ultrasonic sensing (acoustic ranging, typically 40-400 kHz in air). It spans physical principles, waveform design, signal processing, antenna and transducer behavior, error sources, interfaces, calibration, safety, and selection criteria.

Part numbers, ranges, frequencies, and accuracy figures are typical product-class values. Real behavior varies by manufacturer, firmware, mounting, target, and environment, so validate against current datasheets and bench tests. Coordinate convention: sensor frame with $X$ forward, $Y$ left, $Z$ up (right-handed, ROS REP 103 style), azimuth $\theta$ counter-clockwise about $Z$, elevation $\phi$ up from the $XY$ plane. Radial velocity is positive when a target moves away from the sensor [convention varies by vendor].

**Key Points**

- Radar and ultrasonic sensors both measure range from echo delay, but the carrier physics differs: electromagnetic waves travel at $c\approx3\times10^8$ m/s, while sound travels at roughly 343 m/s in air at 20 °C.
- Millimeter-wave radar, especially FMCW, measures range, radial velocity, and angle simultaneously and is largely unaffected by rain, fog, dust, smoke, and lighting.
- Radar has coarse angular resolution and sparse point clouds compared with LiDAR, and it suffers from multipath, ghost targets, and clutter.
- Ultrasonic sensors are inexpensive, short-range (centimeters to a few meters) proximity sensors with wide beams, which makes them good for near-field detection and poor for localization of small features.
- Ultrasonic range depends on air temperature (through the speed of sound), and it is degraded by soft absorbing surfaces, angled surfaces, wind, and acoustic noise.
- Both families complement cameras and LiDAR because their failure modes are largely independent.

### Sensing Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 250" width="100%" role="img" aria-label="Radar and ultrasonic sensing signal chains">
<title>Radar and Ultrasonic Signal Chains (svg_diagram)</title>
<g font-family="sans-serif" fill="currentColor" text-anchor="middle">
<text x="450" y="24" font-size="16" font-weight="bold">Radar and Ultrasonic Signal Chains (svg_diagram)</text>
<text x="40" y="62" font-size="13" font-weight="bold" text-anchor="start">FMCW radar</text>
<rect x="15" y="72" width="130" height="62" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="80" y="98" font-size="12" font-weight="bold">Chirp gen</text>
<text x="80" y="118" font-size="11">PLL / VCO</text>
<rect x="175" y="72" width="130" height="62" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="240" y="98" font-size="12" font-weight="bold">TX / RX array</text>
<text x="240" y="118" font-size="11">Antennas</text>
<rect x="335" y="72" width="130" height="62" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="400" y="98" font-size="12" font-weight="bold">Mixer + ADC</text>
<text x="400" y="118" font-size="11">Beat signal</text>
<rect x="495" y="72" width="130" height="62" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="560" y="98" font-size="12" font-weight="bold">FFT chain</text>
<text x="560" y="118" font-size="11">Range-Doppler-Angle</text>
<rect x="655" y="72" width="130" height="62" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="720" y="98" font-size="12" font-weight="bold">CFAR + track</text>
<text x="720" y="118" font-size="11">Detections</text>
<text x="40" y="170" font-size="13" font-weight="bold" text-anchor="start">Ultrasonic</text>
<rect x="15" y="180" width="130" height="55" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="80" y="204" font-size="12" font-weight="bold">Burst driver</text>
<text x="80" y="222" font-size="11">40 kHz</text>
<rect x="175" y="180" width="130" height="55" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="240" y="204" font-size="12" font-weight="bold">Transducer</text>
<text x="240" y="222" font-size="11">Piezo, TX/RX</text>
<rect x="335" y="180" width="130" height="55" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="400" y="204" font-size="12" font-weight="bold">Amp + filter</text>
<text x="400" y="222" font-size="11">Time-gain control</text>
<rect x="495" y="180" width="130" height="55" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="560" y="204" font-size="12" font-weight="bold">Envelope + ToF</text>
<text x="560" y="222" font-size="11">Threshold / DSP</text>
<rect x="655" y="180" width="130" height="55" rx="8" fill="none" stroke="#888" stroke-width="1.5" />
<text x="720" y="204" font-size="12" font-weight="bold">Range output</text>
<text x="720" y="222" font-size="11">Temp-compensated</text>
</g>
<g stroke="#888" stroke-width="1.5" marker-end="url(#ra)">
<line x1="145" y1="103" x2="173" y2="103" />
<line x1="305" y1="103" x2="333" y2="103" />
<line x1="465" y1="103" x2="493" y2="103" />
<line x1="625" y1="103" x2="653" y2="103" />
<line x1="145" y1="207" x2="173" y2="207" />
<line x1="305" y1="207" x2="333" y2="207" />
<line x1="465" y1="207" x2="493" y2="207" />
<line x1="625" y1="207" x2="653" y2="207" />
</g>
</svg>

### Part 1: Radar Fundamentals

#### Electromagnetic Propagation and Bands

| Band | Frequency | Wavelength | Typical Robotics Use |
| --- | --- | --- | --- |
| 24 GHz ISM | 24.0-24.25 GHz | about 12.5 mm | Low-cost presence/motion, short-range blind-spot, legacy automotive |
| 60 GHz | 57-64 GHz (region-dependent) | about 5 mm | Short-range sensing, gesture, presence, vital signs, small modules |
| 76-81 GHz | 76-77 GHz and 77-81 GHz | about 3.9 mm | Automotive and mobile-robot radar, imaging radar, up to 4 GHz bandwidth |

Wavelength is $\lambda=c/f$. At 77 GHz, $\lambda\approx3.9$ mm, which allows compact antenna arrays and fine Doppler sensitivity. Frequency allocations, permitted bandwidth, and transmit power limits are regulated per region (for example, FCC and ETSI rules), so confirm certification status for the target market.

Atmospheric and weather attenuation at millimeter-wave frequencies is small at the ranges robots use: heavy rain adds on the order of a few dB/km at 77 GHz (value varies with rain rate), which is negligible over 100 m compared with the geometric spreading loss. Water films on a radome add loss and detuning, so keep the radome clean and use a material specified for the band.

#### Radar Range Equation

Received power from a point-like target with radar cross section (RCS) $\sigma$:

$$P_r=\frac{P_t\,G_t\,G_r\,\lambda^2\,\sigma}{(4\pi)^3\,R^4\,L}$$

where $P_t$ is transmit power, $G_t$ and $G_r$ are antenna gains, $L$ aggregates system losses. Return power falls as $R^{-4}$, so doubling range costs 12 dB. Maximum range at a minimum detectable signal $P_{min}$:

$$R_{max}=\left[\frac{P_t\,G_t\,G_r\,\lambda^2\,\sigma}{(4\pi)^3\,P_{min}\,L}\right]^{1/4}$$

Because of the fourth root, a 10 dB gain in link budget extends range by only about $10^{10/40}\approx1.78\times$.

Typical RCS values [Inference: orders of magnitude, strongly dependent on aspect angle, frequency, and material]:

| Target | Approximate RCS |
| --- | --- |
| Pedestrian | about 0.5-1 m² (about −3 to 0 dBsm) |
| Bicycle/cyclist | about 1-3 m² |
| Passenger car (rear aspect) | about 10-100 m² (10-20 dBsm) |
| Metal corner reflector | Very large relative to its size |
| Small plastic or foam object | Far below 0.1 m²; may be undetectable |

Radar sees metal and water-containing bodies well and sees dry plastic, foam, and wood poorly. This material dependence makes radar a poor sole sensor for small non-metallic obstacles.

#### Radar Types

| Type | Waveform | Strengths | Limitations |
| --- | --- | --- | --- |
| Pulsed radar | Short high-power pulses | Simple, long range | Wide bandwidth needed for fine resolution; blind zone during transmit |
| FMCW | Linear frequency chirps | Range, velocity, angle; low peak power; single-chip integration | Needs fast ADC and processing; chirp design trade-offs |
| CW (Doppler) | Single tone | Velocity only; simple | No range |
| FSK-CW | Two or more tones | Range and velocity cheaply | Ambiguity with multiple targets |
| PMCW/OFDM | Phase-coded or multicarrier | Interference resilience, flexible coding | Higher computational and ADC cost |

FMCW dominates robotics and automotive radar and is the focus of the rest of this part.

#### FMCW Principle

The transmitter sweeps frequency linearly over bandwidth $B$ in chirp time $T_c$, giving slope $S=B/T_c$. The received echo is a delayed copy with delay $\tau=2R/c$. Mixing the transmitted and received signals yields an intermediate-frequency (IF) beat tone:

$$f_b=S\,\tau=\frac{2\,S\,R}{c}\quad\Rightarrow\quad R=\frac{c\,f_b}{2S}$$

**Range resolution** is set by bandwidth:

$$\delta R=\frac{c}{2B}$$

A 4 GHz sweep gives $\delta R=3.75$ cm. A 150 MHz sweep gives 1 m.

**Maximum range** is limited by the IF sampling rate $f_s$ (complex sampling assumed; for real sampling the usable range halves):

$$R_{max}=\frac{f_s\,c}{2S}\quad\text{(complex IF)},\qquad R_{max}=\frac{f_s\,c}{4S}\quad\text{(real IF)}$$

#### Velocity from Doppler

A target moving with radial velocity $v$ shifts the received frequency by $f_D=2v/\lambda$. In FMCW, the velocity appears as a phase change between successive chirps at the same range bin. With chirp repetition interval $T_{PRI}$ and $N_c$ chirps in a frame, the phase advance per chirp is:

$$\Delta\varphi=\frac{4\pi\,v\,T_{PRI}}{\lambda}$$

An FFT across chirps (slow time) for each range bin resolves velocity:

$$\delta v=\frac{\lambda}{2\,N_c\,T_{PRI}},\qquad v_{max}=\pm\frac{\lambda}{4\,T_{PRI}}$$

The maximum unambiguous velocity falls as chirp spacing grows, so velocity and range design requirements trade off against each other.

**Example**

A 77 GHz FMCW radar uses $B=1.5$ GHz, $T_c=40\ \mu\text{s}$, chirp repetition interval $T_{PRI}=50\ \mu\text{s}$, $N_c=128$ chirps per frame, and a complex IF sampling rate $f_s=10$ MHz.

$$\lambda=\frac{3\times10^8}{77\times10^9}=3.896\ \text{mm}$$



$$S=\frac{B}{T_c}=\frac{1.5\times10^9}{40\times10^{-6}}=3.75\times10^{13}\ \text{Hz/s}$$



$$\delta R=\frac{c}{2B}=\frac{3\times10^8}{2\times1.5\times10^9}=10\ \text{cm}$$



$$R_{max}=\frac{f_s\,c}{2S}=\frac{10^7\times3\times10^8}{2\times3.75\times10^{13}}=40\ \text{m}$$



$$v_{max}=\frac{\lambda}{4T_{PRI}}=\frac{3.896\times10^{-3}}{4\times50\times10^{-6}}\approx19.5\ \text{m/s}$$



$$\delta v=\frac{\lambda}{2N_cT_{PRI}}=\frac{3.896\times10^{-3}}{2\times128\times50\times10^{-6}}\approx0.30\ \text{m/s}$$

The beat frequency for a target at 20 m:

$$f_b=\frac{2SR}{c}=\frac{2\times3.75\times10^{13}\times20}{3\times10^8}=5\ \text{MHz}$$

**Output**

- Range resolution is 10 cm, maximum range 40 m, velocity span about ±19.5 m/s, and velocity resolution about 0.30 m/s.
- A 20 m target produces a 5 MHz beat, which is inside the 10 MHz complex-sampling span (Nyquist for complex IF is $f_s$ wide, so $\pm5$ MHz is the edge here). In a real design, keep targets away from the band edge, since filter roll-off reduces sensitivity there.
- Increasing $T_c$ at fixed $B$ lowers the slope and the beat frequency at a given range, extending $R_{max}$ for the same ADC rate, at the cost of a longer frame and a lower unambiguous velocity.

#### Range-Doppler Processing

```mermaid
flowchart LR
    A["ADC samples: chirps x samples x RX channels"] --> B["Windowing (e.g., Hann)"]
    B --> C["Range FFT (fast time)"]
    C --> D["Static clutter removal / mean subtraction"]
    D --> E["Doppler FFT (slow time)"]
    E --> F["Range-Doppler map (power)"]
    F --> G["CFAR detection"]
    G --> H["Angle estimation (FFT / MUSIC / Capon)"]
    H --> I["Point cloud: range, velocity, azimuth, elevation, RCS"]
    I --> J["Clustering, tracking (Kalman)"]
```

```python
import numpy as np

def range_doppler_map(adc, win_range=True, win_doppler=True, remove_static=False):
    """
    adc: complex array [num_chirps, num_samples] for one RX channel.
    Returns |RD| with shape [num_chirps (Doppler), num_samples (range)], Doppler-centered.
    """
    n_chirps, n_samp = adc.shape
    x = adc.copy()
    if win_range:
        x *= np.hanning(n_samp)[None, :]
    rng = np.fft.fft(x, axis=1)                    # range FFT per chirp
    if remove_static:
        rng -= rng.mean(axis=0, keepdims=True)     # zero-Doppler (static clutter) suppression
    if win_doppler:
        rng *= np.hanning(n_chirps)[:, None]
    rd = np.fft.fftshift(np.fft.fft(rng, axis=0), axes=0)
    return np.abs(rd)

def axes(n_chirps, n_samp, fs, slope, t_pri, lam, c=3e8):
    r = np.arange(n_samp) * (fs / n_samp) * c / (2 * slope)       # range axis (complex IF)
    f_d = np.fft.fftshift(np.fft.fftfreq(n_chirps, d=t_pri))
    v = f_d * lam / 2                                              # velocity axis
    return r, v
```

Mean subtraction along slow time removes zero-Doppler returns, which suppresses static clutter but also removes truly stationary targets. Apply it only when only moving targets matter, or compensate for ego-motion first.

#### CFAR Detection

Constant False Alarm Rate (CFAR) detectors adapt the threshold to the local noise and clutter level so the false-alarm probability stays approximately constant. For cell-averaging CFAR (CA-CFAR), the threshold for a cell under test is:

$$T=\alpha\,\hat{P}_n,\qquad \hat{P}_n=\frac{1}{N}\sum_{i=1}^{N}x_i$$

where $\hat{P}_n$ is the mean of $N$ training cells around the cell under test (excluding guard cells), and for square-law detected Gaussian noise the scaling factor for false-alarm probability $P_{fa}$ is:

$$\alpha=N\left(P_{fa}^{-1/N}-1\right)$$

```python
import numpy as np
from scipy.signal import convolve2d

def ca_cfar_2d(rd_power, guard=(2, 2), train=(8, 8), pfa=1e-4):
    """
    2D CA-CFAR on a power map [n_doppler, n_range]. Returns a boolean detection mask.
    Edge cells use truncated windows (fewer training cells), so edges are less reliable.
    """
    gd, gr = guard
    td, tr = train
    full = np.ones((2 * (gd + td) + 1, 2 * (gr + tr) + 1))
    inner = np.zeros_like(full)
    inner[td:td + 2 * gd + 1, tr:tr + 2 * gr + 1] = 1.0
    kernel = full - inner
    n_train = kernel.sum()

    noise = convolve2d(rd_power, kernel, mode="same", boundary="symm") / n_train
    alpha = n_train * (pfa ** (-1.0 / n_train) - 1.0)
    return rd_power > alpha * noise
```

Variants: OS-CFAR (ordered statistic) handles closely spaced targets better, and GO/SO-CFAR variants manage clutter edges. The probability-of-false-alarm scaling formula applies under the stated noise assumptions, so verify on recorded data.

### Part 2: Angle Estimation and Antenna Arrays

#### Angular Resolution

For a uniform linear array of $N$ elements with spacing $d=\lambda/2$, the approximate beamwidth and resolution near boresight is:

$$\delta\theta\approx\frac{2}{N}\ \text{rad}\ (\text{for } d=\lambda/2),\qquad \delta\theta\approx\frac{\lambda}{N\,d\,\cos\theta}$$

A single TX with 4 RX gives $\delta\theta\approx29^\circ$ (coarse). Angular resolution grows with aperture, so high resolution needs many (virtual) elements.

#### MIMO Radar and Virtual Arrays

With $N_{TX}$ transmit and $N_{RX}$ receive antennas whose TX signals are separated (time-division, frequency-division, or code-division multiplexing), the system forms a virtual array of $N_{TX}\times N_{RX}$ elements. Example: 3 TX and 4 RX yield 12 virtual channels, and 12 elements at half-wavelength spacing give $\delta\theta\approx2/12\approx0.167$ rad ≈ 9.6° at boresight. Imaging radars with large virtual arrays (hundreds of channels) reach sub-degree resolution in azimuth and some elevation capability.

TDM-MIMO alternates transmitters chirp by chirp, which halves (or further divides) the effective chirp rate and lowers the maximum unambiguous velocity by a factor of $N_{TX}$. A moving target between TX slots also introduces a phase error that must be compensated before angle estimation.

#### Angle-of-Arrival Estimation

For a target at azimuth $\theta$, adjacent elements at spacing $d$ see a phase difference:

$$\Delta\psi=\frac{2\pi\,d\,\sin\theta}{\lambda}\quad\Rightarrow\quad\theta=\arcsin\!\left(\frac{\lambda\,\Delta\psi}{2\pi\,d}\right)$$

For $d=\lambda/2$, the unambiguous field of view is $\pm90^\circ$. Wider spacing causes grating-lobe ambiguity.

| Method | Principle | Properties |
| --- | --- | --- |
| Angle FFT (beamforming) | FFT across antenna channels | Fast, robust; resolution limited by aperture (Rayleigh) |
| Capon/MVDR | Minimum-variance beamformer | Better resolution; needs covariance estimate |
| MUSIC / ESPRIT | Subspace methods | Super-resolution with sufficient SNR and known source count; sensitive to calibration error |
| Compressive sensing / learned | Sparse recovery, neural networks | High resolution; compute and training cost |

```python
import numpy as np

def angle_fft(snapshot, n_fft=64, d_over_lambda=0.5):
    """
    snapshot: complex vector [n_virtual_channels] at one range-Doppler detection.
    Returns (azimuth_deg_of_peak, spectrum_dB). Assumes a uniform linear virtual array.
    """
    n = snapshot.size
    w = np.hanning(n)
    spec = np.fft.fftshift(np.fft.fft(snapshot * w, n_fft))
    sin_theta = np.fft.fftshift(np.fft.fftfreq(n_fft)) / d_over_lambda
    valid = np.abs(sin_theta) <= 1.0
    power = 20 * np.log10(np.abs(spec) + 1e-12)
    power[~valid] = -np.inf
    k = np.argmax(power)
    return np.degrees(np.arcsin(sin_theta[k])), power
```

Angle accuracy depends on antenna calibration (inter-channel phase and gain mismatch), mutual coupling, and radome effects. Production radars apply per-unit calibration vectors measured in an anechoic chamber.

#### Radar Output Formats

| Format | Content | Typical Use |
| --- | --- | --- |
| Raw ADC data | IF samples per chirp and channel | Research, custom DSP |
| Range-Doppler(-Angle) cubes | Processed spectra | Learned detectors on radar tensors |
| Point cloud (detections) | Range, azimuth, elevation, radial velocity, RCS/SNR | Most robotic integrations |
| Object list / tracks | Tracked objects with state and covariance | Automotive-style outputs over CAN |

Radar point clouds are much sparser than LiDAR and each point carries a measured Doppler velocity, which is a distinguishing capability.

### Part 3: Radar Artifacts and Error Sources

| Artifact | Cause | Mitigation |
| --- | --- | --- |
| Multipath/ghost targets | Reflections via walls, floors, guardrails create apparent targets at longer range | Multipath-aware tracking, map consistency, Doppler consistency checks |
| Clutter | Strong returns from ground, walls, and structures | Zero-Doppler suppression, CFAR, ego-motion compensation |
| Sidelobes | Strong target leaks into adjacent bins | Windowing, tapered arrays, CFAR with guard cells |
| Range-Doppler coupling | Motion during a chirp shifts apparent range (significant in slow chirps) | Short chirps, joint estimation |
| Velocity ambiguity | Doppler exceeds $\pm v_{max}$ | Multiple chirp repetition intervals, staggered PRI |
| Angle ambiguity | Wide element spacing | Half-wavelength spacing, multi-baseline processing |
| Close-range blind zone | Leakage and receiver recovery near the antennas | Hardware design, minimum range specification |
| Interference | Other radars in the same band | Chirp randomization, frequency hopping, interference mitigation in DSP |
| Radome distortion | Material, thickness, dirt, ice | Specified radome design, keep clean, avoid metallic paint |
| Phase noise | Oscillator impurities raise the noise floor around strong targets | Higher-quality PLL; affects weak targets near strong ones |
| Micro-Doppler | Rotating parts, swinging limbs add Doppler sidebands | Exploit for classification (gait, rotors); can confuse tracking |

Mutual interference occurs when another radar's chirp crosses the receiver passband and raises the noise floor over part of the chirp. Mitigation methods include time-domain detection and zeroing or interpolation of corrupted samples, randomizing chirp start times and slopes, and coordinated scheduling. Whether a given sensor implements these must be verified in its documentation.

### Part 4: Radar Processing for Robotics

#### Ego-Motion Estimation from Doppler

For a static target at azimuth $\theta$, the measured radial velocity is the projection of the sensor's own velocity onto the line of sight. For a planar sensor with velocity $(v_x,v_y)$ in the sensor frame:

$$v_r=-\left(v_x\cos\theta+v_y\sin\theta\right)\quad\text{(sign depends on convention)}$$

Detections from static scenery fit this sinusoidal relationship, while moving targets are outliers. RANSAC or robust least squares recovers the ego-velocity:

```python
import numpy as np

def estimate_ego_velocity(az_rad, v_radial, iters=100, thresh=0.15, seed=0):
    """
    Fit [vx, vy] with v_r = -(vx*cos(a) + vy*sin(a)) via RANSAC + least squares.
    az_rad, v_radial: arrays over detections. Returns (vx, vy, inlier_mask).
    """
    rng = np.random.default_rng(seed)
    A = -np.stack([np.cos(az_rad), np.sin(az_rad)], axis=1)
    best_inl = None
    for _ in range(iters):
        idx = rng.choice(len(az_rad), size=2, replace=False)
        try:
            sol = np.linalg.solve(A[idx], v_radial[idx])
        except np.linalg.LinAlgError:
            continue
        inl = np.abs(A @ sol - v_radial) < thresh
        if best_inl is None or inl.sum() > best_inl.sum():
            best_inl = inl
    if best_inl is None or best_inl.sum() < 2:
        return np.nan, np.nan, np.zeros_like(az_rad, bool)
    sol, *_ = np.linalg.lstsq(A[best_inl], v_radial[best_inl], rcond=None)
    return sol[0], sol[1], best_inl
```

This yields a radar-only velocity estimate that does not drift with wheel slip and works in conditions where cameras and LiDAR degrade. The estimate needs enough static detections spread over azimuth, and a single narrow-FOV sensor makes the lateral component poorly observable.

#### Tracking

A constant-velocity Kalman filter tracks each object. With state $\mathbf{x}=[x,y,v_x,v_y]^T$ and measurement of range, azimuth, and radial velocity, the measurement model is nonlinear, so use an EKF or UKF:

$$\mathbf{z}=\begin{bmatrix}\sqrt{x^2+y^2}\\\operatorname{atan2}(y,x)\\\dfrac{x v_x+y v_y}{\sqrt{x^2+y^2}}\end{bmatrix}+\mathbf{w}$$

Data association options include nearest-neighbor with gating (Mahalanobis distance), global nearest neighbor (Hungarian algorithm), and JPDA or MHT for dense clutter. Doppler gives an additional association cue.

#### Radar SLAM and Odometry

| Approach | Description | Notes |
| --- | --- | --- |
| Doppler ego-velocity odometry | Integrate velocity estimates | Drifts; robust to weather |
| Scan matching on sparse point clouds | ICP/NDT on accumulated detections | Sparse, noisy; needs accumulation and outlier handling |
| Radar occupancy/intensity grids | Accumulate returns over time | Useful for localization against a prior radar map |
| Scanning (spinning) radar imaging | High-resolution polar intensity images | Feature extraction in the polar frame; used for large outdoor platforms |
| Radar-inertial fusion | Doppler plus IMU in a filter or factor graph | Robust state estimation in degraded visibility |

#### Radar-Camera and Radar-LiDAR Fusion

| Level | Method | Notes |
| --- | --- | --- |
| Early (raw/tensor) | Combine radar tensors with image features in a network | Strong performance; needs synchronized data and training |
| Mid (feature) | Project radar detections onto the image plane and fuse features | Elevation uncertainty complicates projection |
| Late (object) | Associate tracks from each sensor | Robust, modular |

Radar elevation is often coarse or absent, so projecting radar points into an image requires assumptions about height. Extrinsic calibration uses corner reflectors (strong, point-like targets) visible to both radar and the reference sensor.

### Part 5: Radar Hardware and Interfaces

#### Integrated Radar Modules

Single-chip FMCW transceivers integrate PLL, TX/RX chains, ADCs, and sometimes DSP and MCU cores. Typical module classes:

| Class | Typical Use | Output |
| --- | --- | --- |
| 60 GHz short-range | Presence, gesture, close-range obstacle sensing, vital signs | Range, motion, simple detections |
| 77 GHz cascaded imaging | Automotive-class perception, large mobile robots | Dense point cloud, Doppler |
| Spinning (mechanical scanning) | Large outdoor robots, mining, marine | Polar intensity image |
| 24 GHz | Low-cost motion and speed | Velocity or simple range |

#### Interfaces

| Interface | Notes |
| --- | --- |
| CAN / CAN FD | Object lists and configuration; low bandwidth |
| Automotive Ethernet / Ethernet UDP | Point clouds and raw data |
| SPI / UART | Module-level integration, configuration, low-rate output |
| LVDS / CSI-2 | Raw ADC streaming to an external processor |
| ROS 2 | Driver nodes publish `sensor_msgs/PointCloud2` or vendor-specific messages; field layout varies (x, y, z, velocity, SNR/RCS) |

Check message fields (`msg.fields`) rather than assuming names, and confirm whether the velocity field is radial or Cartesian.

#### ROS 2 Radar Subscriber

```python
import numpy as np
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import PointCloud2
from sensor_msgs_py import point_cloud2


class RadarListener(Node):
    def __init__(self):
        super().__init__("radar_listener")
        # Topic and field names depend on the driver; adjust to the actual output.
        self.sub = self.create_subscription(
            PointCloud2, "/radar/points", self.on_cloud, qos_profile_sensor_data)

    def on_cloud(self, msg: PointCloud2):
        names = {f.name for f in msg.fields}
        wanted = [n for n in ("x", "y", "z", "velocity", "snr") if n in names]
        pts = point_cloud2.read_points(msg, field_names=wanted, skip_nans=True)
        if pts.size == 0:
            return
        rng = np.sqrt(pts["x"] ** 2 + pts["y"] ** 2 + pts["z"] ** 2)
        stamp = msg.header.stamp.sec + msg.header.stamp.nanosec * 1e-9
        self.get_logger().info(
            f"t={stamp:.3f} n={pts.size} range[min,max]=[{rng.min():.2f},{rng.max():.2f}] fields={wanted}")


def main():
    rclpy.init()
    rclpy.spin(RadarListener())
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

#### Radar Calibration

| Item | Method |
| --- | --- |
| Antenna channel phase/gain | Anechoic chamber or corner reflector at known angles; store per-channel complex corrections |
| Range offset | Measure a corner reflector at a surveyed distance; correct fixed delay |
| Angle/boresight | Corner reflector sweep; align with the mechanical axis |
| Extrinsic to robot frame | Corner reflectors with known positions seen by a reference sensor (LiDAR, total station) |
| Temperature | Characterize drift in phase and gain; apply compensation tables |

Mounting behind a bumper or cover changes gain, phase, and boresight, so calibrate with the final radome installed.

### Part 6: Ultrasonic Fundamentals

#### Acoustic Propagation

Ultrasonic ranging measures the round-trip time of an acoustic burst. The speed of sound in dry air depends on temperature:

$$c_s\approx331.3\sqrt{1+\frac{T_C}{273.15}}\ \text{m/s}\ \approx\ 331.3+0.606\,T_C\ \text{m/s}$$

At 20 °C, $c_s\approx343.4$ m/s. At 0 °C, 331.3 m/s, and at 40 °C, 354.8 m/s. Humidity and pressure contribute smaller effects (the humidity effect is typically below about 0.5% for common conditions) [Inference: magnitude depends on temperature and humidity ranges].

$$R=\frac{c_s\,t_{echo}}{2}$$

**Example**

An echo returns after $t=11.66$ ms at 20 °C:

$$R=\frac{343.4\times0.01166}{2}\approx2.00\ \text{m}$$

If the same time of flight is interpreted with the 20 °C speed at an actual air temperature of 0 °C ($c_s=331.3$ m/s), the true range is:

$$R_{true}=\frac{331.3\times0.01166}{2}\approx1.93\ \text{m}$$

**Output**

- Ignoring temperature produces a 7 cm (about 3.7%) range error across a 20 °C difference at 2 m. Temperature compensation using an onboard sensor is standard practice.
- A measurement path with a temperature gradient (for example, over a hot surface) produces errors that single-point compensation cannot remove.

#### Wavelength and Resolution

$$\lambda_s=\frac{c_s}{f}$$

At 40 kHz and 343 m/s, $\lambda_s\approx8.6$ mm. At 200 kHz, $\lambda_s\approx1.7$ mm. Higher frequency improves resolution and narrows the beam for a given aperture, but air attenuation rises steeply with frequency, which limits range.

Range resolution depends on burst length and bandwidth: for a burst of duration $\tau_b$, resolution is on the order of $c_s\tau_b/2$. A 40 kHz transducer with a 10-cycle burst has $\tau_b=250\ \mu\text{s}$ and resolution of about 4.3 cm. The transducer's ringing after transmit sets the blind zone.

#### Attenuation in Air

Sound attenuation in air increases approximately with the square of frequency in the ultrasonic range and depends on humidity. Typical values [Inference: depend strongly on temperature and relative humidity, so treat as orders of magnitude]:

| Frequency | Approximate Attenuation |
| --- | --- |
| 40 kHz | about 1 dB/m |
| 100 kHz | about 3-6 dB/m |
| 200 kHz | about 10-20 dB/m |

Combined with geometric spreading, which gives the same $R^{-4}$-type round-trip loss for a small target (and $R^{-2}$ for a large flat target in the far field), these limit practical range at 40 kHz to a few meters and at 200+ kHz to well under a meter or two.

#### Transducers

| Type | Principle | Properties |
| --- | --- | --- |
| Piezoelectric ceramic (closed-type, 40 kHz) | Resonant disk with a diaphragm | Cheap, narrowband (high Q), common in modules; good sensitivity near resonance |
| Piezoelectric (open-type) | Open diaphragm | Wider bandwidth, less sealed |
| Waterproof/automotive | Aluminum cup with potted piezo | Rugged, sealed; automotive parking-sensor class |
| MEMS ultrasonic (PMUT/CMUT) | Micromachined membranes | Small, array-capable, on-chip integration; shorter range at low power |
| Capacitive (electrostatic) | Charged membrane | Wide bandwidth, good for higher frequency; needs bias voltage |

A transducer acts as both transmitter and receiver (single transducer, time-shared) or as a separate TX/RX pair. Single-transducer designs have a blind zone while ringing decays (typically 10-30 cm), and separate TX/RX reduces it.

#### Beam Pattern

A circular piston transducer of diameter $a$ has a main-lobe half-power beamwidth approximately:

$$\theta_{-3dB}\approx2\arcsin\!\left(\frac{0.51\,\lambda_s}{a}\right)$$

For $a=16$ mm and $\lambda_s=8.6$ mm: $\theta_{-3dB}\approx2\arcsin(0.274)\approx32^\circ$. Typical hobby and industrial 40 kHz units have beamwidths of roughly 30-60°, and the cone widens with range. Wide beams give robust detection of objects but poor lateral resolution, and they also pick up floor and wall reflections at oblique angles.

At range $R$ the lateral beam footprint is approximately $2R\tan(\theta_{-3dB}/2)$. For a 32° beam at 2 m: $2\times2\times\tan16^\circ\approx1.15$ m. The reported range is the closest echo within this cone, not the target at the beam axis.

#### Target Dependence

| Target Property | Effect |
| --- | --- |
| Hard, flat, perpendicular surface | Strong echo |
| Surface tilted beyond roughly 15-30° | Specular reflection away from the sensor; echo weak or lost |
| Soft/porous (foam, fabric, clothing) | Absorption; weak echo, shortened range |
| Small or thin objects (wires, poles) | Weak echo; may be missed depending on size relative to wavelength |
| Curved surfaces | Scatter energy; weaker returns |
| Rough surfaces | More diffuse reflection; detectable from more angles |

Corners and concave geometries create multipath and can produce ghost ranges (double bounces).

### Part 7: Ultrasonic Measurement Techniques

#### Time-of-Flight with Threshold Detection

The simplest approach triggers when the received envelope crosses a threshold. Weak echoes cross late (a form of walk error), and the apparent range increases for lower amplitude targets. Time-gain control (TGC) raises the receiver gain with time after transmit to compensate for spreading and attenuation, with the gain ramp matched to expected loss.

#### Typical Module Workflow (Trigger-Echo)

A common 40 kHz module (HC-SR04-class) uses a trigger pulse and returns a pulse whose width equals the round-trip time:

```c
#include <stdint.h>
#include <stdbool.h>

/* Platform hooks (implemented per MCU) */
extern void     gpio_write(int pin, int level);
extern int      gpio_read(int pin);
extern uint32_t micros(void);                 /* free-running microsecond timer */
extern void     delay_us(uint32_t us);

#define TRIG_PIN 5
#define ECHO_PIN 6
#define ECHO_TIMEOUT_US 30000UL               /* about 5 m round trip at 343 m/s */

static float speed_of_sound_mps(float temp_c) { return 331.3f + 0.606f * temp_c; }

/* Returns true on valid echo; writes range in meters. */
bool ultrasonic_measure(float temp_c, float *range_m)
{
    gpio_write(TRIG_PIN, 0); delay_us(2);
    gpio_write(TRIG_PIN, 1); delay_us(10);     /* 10 us trigger pulse */
    gpio_write(TRIG_PIN, 0);

    uint32_t t0 = micros();
    while (!gpio_read(ECHO_PIN)) {             /* wait for echo line high */
        if (micros() - t0 > ECHO_TIMEOUT_US) return false;
    }
    uint32_t t_rise = micros();
    while (gpio_read(ECHO_PIN)) {              /* measure high time */
        if (micros() - t_rise > ECHO_TIMEOUT_US) return false;
    }
    uint32_t dt_us = micros() - t_rise;

    *range_m = speed_of_sound_mps(temp_c) * ((float)dt_us * 1e-6f) * 0.5f;
    return true;
}
```

Busy-wait polling blocks the MCU, so production code uses input-capture timers or interrupts, and waits for the ring-down time between measurements so a previous echo does not corrupt the next. A measurement cycle of 30-60 ms is typical, giving an update rate below roughly 20-30 Hz per sensor.

#### Array Operation and Crosstalk

Multiple ultrasonic sensors firing simultaneously hear each other's bursts (direct and reflected), producing false ranges. Mitigation:

| Method | Description |
| --- | --- |
| Sequential firing (TDM) | Fire one sensor at a time; update rate drops with sensor count |
| Group firing | Fire sensors that are mutually out of beam in the same slot |
| Coded bursts | Frequency-shift or phase-coded signatures, matched-filter reception |
| Cross-validation | Echo accepted only from the sensor that fired, others listen for triangulation |

With 8 sensors fired sequentially at 40 ms each, each sensor updates every 320 ms (3.1 Hz), which is too slow for fast robots, so grouping or coded signaling is common in mobile platforms.

#### Triangulation and Localization

Two receivers measuring a transmitter's burst (or a stationary beacon) triangulate position. For a reflecting target, two sensors at known separation $d$ measuring ranges $r_1,r_2$ give a 2D position by circle intersection:

$$x=\frac{r_1^2-r_2^2+d^2}{2d},\qquad y=\pm\sqrt{r_1^2-x^2}$$

(Origin at sensor 1, sensor 2 on the $x$ axis at distance $d$.) The sign ambiguity requires knowing which side the target lies on. Ultrasonic beacon systems (for indoor positioning) use one-way time of flight with synchronization over a radio or infrared channel.

#### Advanced Signal Processing

| Technique | Benefit |
| --- | --- |
| Matched filter (pulse compression) with chirped or coded bursts | Better SNR and range resolution without longer blind zones |
| Echo envelope analysis (Hilbert transform) | Peak and first-arrival detection with sub-wavelength timing |
| Phase/zero-crossing timing | Sub-millimeter precision in controlled conditions |
| Phased arrays | Beam steering and imaging at short range |
| Doppler/continuous-wave | Velocity and wind estimation |

```python
import numpy as np
from scipy.signal import hilbert, chirp, correlate

def matched_filter_range(rx, tx_template, fs, temp_c=20.0):
    """Return the range (m) of the strongest echo via matched filtering; rx and tx at sample rate fs."""
    c = 331.3 + 0.606 * temp_c
    corr = correlate(rx, tx_template, mode="valid")
    env = np.abs(hilbert(corr))
    lag = int(np.argmax(env))
    return c * (lag / fs) / 2.0

# Example transmit waveform: a 36-44 kHz up-chirp sampled at 400 kHz, 1 ms long
fs = 400_000
t = np.arange(int(1e-3 * fs)) / fs
tx = chirp(t, f0=36_000, f1=44_000, t1=t[-1], method="linear")
```

Chirped waveforms need a transducer with enough bandwidth, which narrowband resonant 40 kHz disks lack.

### Part 8: Ultrasonic Error Sources and Mitigation

| Issue | Cause | Mitigation |
| --- | --- | --- |
| Temperature-dependent range error | Speed of sound varies about 0.17%/°C | Onboard temperature sensor and compensation |
| Missed detections on angled surfaces | Specular reflection away from the sensor | Mount to view surfaces more perpendicularly; add sensors at different angles |
| Failure on soft or absorbing objects | Low reflectivity | Combine with other modalities (bumper, ToF, radar) |
| Blind zone | Transducer ringing | Separate TX/RX, damping, minimum range specification |
| False echoes (reverberation, second echoes) | Multiple bounces between sensor and target | Wait for ring-down; echo gating and tracking |
| Acoustic interference | Other ultrasonic sources, compressed air, motors, brake squeal | Frequency choice, coded bursts, shielding, filtering |
| Wind and air turbulence | Refractive and drift effects | Short ranges, averaging; mechanical shrouds |
| Mounting issues | Vibration transmitted through the chassis, reflections off the robot body | Rubber isolation, recessed mounting with a short sound tube |
| Electrical noise | Motor drivers, long unshielded cables | Shielded twisted pair, local conditioning, supply filtering |
| Contamination | Dirt, mud, ice, water film on the face | Waterproof transducers; plan for dropout detection |
| Crosstalk | Multi-sensor firing | Sequencing or coded bursts |

Median filtering across several consecutive readings removes isolated outliers, and a simple state machine (valid, out of range, no echo) should represent explicit statuses instead of mapping a timeout to a numeric distance.

```python
from collections import deque
import statistics

class RangeFilter:
    """Median-of-N filter with a validity window and a simple outlier gate."""
    def __init__(self, n=5, r_min=0.05, r_max=4.0, max_jump_m=0.5):
        self.buf = deque(maxlen=n)
        self.r_min, self.r_max, self.max_jump = r_min, r_max, max_jump_m
        self.last = None

    def update(self, r):
        """r: measured range in meters or None for no echo. Returns (value, status)."""
        if r is None:
            return None, "NO_ECHO"
        if not (self.r_min <= r <= self.r_max):
            return None, "OUT_OF_RANGE"
        if self.last is not None and abs(r - self.last) > self.max_jump and len(self.buf) >= 3:
            # Candidate outlier: hold it out of the buffer unless it persists
            self.buf.append(r)
            if len(self.buf) == self.buf.maxlen and all(abs(x - r) < 0.1 for x in list(self.buf)[-3:]):
                self.last = statistics.median(self.buf)
                return self.last, "OK"
            return self.last, "HOLD"
        self.buf.append(r)
        self.last = statistics.median(self.buf)
        return self.last, "OK"
```

### Part 9: Comparative Analysis and System Design

#### Radar vs Ultrasonic

| Attribute | mmWave Radar (77 GHz FMCW) | Ultrasonic (40 kHz) |
| --- | --- | --- |
| Medium | Electromagnetic | Acoustic in air |
| Propagation speed | $3\times10^8$ m/s | about 343 m/s (temperature dependent) |
| Typical range | Meters to hundreds of meters | About 0.02-5 m |
| Range resolution | Millimeters to meters (bandwidth) | Centimeters (burst/frequency) |
| Angular resolution | Fractions of a degree to tens of degrees (array) | Beam-limited, tens of degrees |
| Velocity measurement | Direct (Doppler) | Not typical in cheap modules |
| Weather robustness | High (rain, fog, dust, smoke) | Affected by wind, temperature gradients, noise |
| Material sensitivity | Strong on metal and water; weak on dry plastic and foam | Weak on soft/porous; strong on hard surfaces |
| Glass/transparent | Largely transparent to radar | Detects glass well (hard surface) |
| Update rate | Tens of Hz | 10-30 Hz per sensor; lower with arrays |
| Cost | Moderate to high (higher for imaging radar) | Very low |
| Regulatory | Spectrum licensing/certification required | Minimal |
| Typical roles | Long-range obstacle detection, velocity sensing, all-weather perception | Near-field proximity, parking-type obstacle detection, liquid level, simple presence |

These are typical product-class figures, not guarantees.

#### Complementary Strengths Across Sensor Types

| Condition | Radar | Ultrasonic | LiDAR | Camera |
| --- | --- | --- | --- | --- |
| Darkness | Works | Works | Works | Degraded without illumination |
| Heavy rain/fog/smoke | Works | Works (short range) | Degraded | Degraded |
| Glass walls/doors | Often passes through | Detects | Often misses or ghosts | Misses or reflects |
| Dark/absorbing surfaces | Depends on material | Hard surfaces fine | Reduced range | Fine under light |
| Small non-metallic objects | Often missed | Detected at short range | Detected | Detected |
| Direct velocity | Yes | No | FMCW only | No |

Ultrasonic sensing is a useful redundant near-field channel for transparent and low-reflectivity-in-optical-bands obstacles, and radar is a robust long-range, all-weather channel.

#### Selection Flow

```mermaid
flowchart TD
    A["Define range, speed, environment, regulatory region"] --> B{"Range beyond about 5 m or need velocity?"}
    B -- Yes --> C{"Need fine angular resolution?"}
    C -- Yes --> D["77-81 GHz MIMO / imaging radar"]
    C -- No --> E["77 GHz or 60 GHz FMCW radar module"]
    B -- No --> F{"Need all-weather, through-cover sensing?"}
    F -- Yes --> G["60 GHz short-range radar"]
    F -- No --> H{"Hard-surface proximity, low cost, short range?"}
    H -- Yes --> I["Ultrasonic transducers (TDM or coded firing)"]
    H -- No --> J["Consider LiDAR, ToF depth, or camera-based sensing"]
    D --> K["Add redundancy: second modality with independent failure mode"]
    E --> K
    G --> K
    I --> K
    J --> K
```

#### Placement and Mounting

- Mount radar behind a radome or cover of specified material and thickness. Metallic paint, thick plastics, and ice layers detune and attenuate. Keep the line of sight free of large metallic structures close to the antenna.
- Tilt radar slightly if ground clutter dominates, and verify the elevation field of view when the robot pitches.
- Mount ultrasonic transducers perpendicular to the expected obstacle surface, recessed or shrouded to reduce chassis-borne vibration and stray reflections, and angled to cover the intended blind spots without ground returns.
- Aim ultrasonic sensors slightly upward when floor reflections cause false detections (verify on rough or reflective floors).

#### Coverage Calculation

For ultrasonic sensors with beamwidth $\beta$ spaced at $s$ along a robot face, adjacent beams overlap beyond a range:

$$R_{overlap}=\frac{s}{2\tan(\beta/2)}$$

**Example**

Sensors spaced 0.20 m apart with 30° beamwidth:

$$R_{overlap}=\frac{0.20}{2\tan15^\circ}=\frac{0.20}{0.536}\approx0.37\ \text{m}$$

**Output**

- Beyond about 0.37 m the beams overlap and cover the full face width. Closer than that, gaps exist between beams where small obstacles can sit undetected, so a bumper or additional sensors may be needed for near-field gaps.

### Part 10: Safety, Standards, and Regulation

| Topic | Notes |
| --- | --- |
| Radar spectrum regulations | Allowed bands, bandwidth, and EIRP differ by region (FCC in the US, ETSI in Europe, others elsewhere). Verify modular certification status of the chosen sensor and any restrictions on integration |
| RF exposure | Millimeter-wave modules transmit low power. Exposure limits (ICNIRP, IEEE C95.1) are typically met by design; confirm in the module documentation |
| Ultrasonic exposure | Airborne ultrasound at high sound pressure levels has recommended exposure limits; typical sensor outputs are far below, but verify for high-power or array systems |
| Functional safety | Neither commodity radar nor ultrasonic modules are safety-rated by default. Safety functions need certified components or a safety architecture validated against ISO 13849, IEC 61508, ISO 26262 (automotive), or ISO 3691-4 (driverless industrial trucks) |
| Personnel detection | Radar presence sensors designed for machine safeguarding exist (consult IEC 61496 family and manufacturer certification) |
| Interference coexistence | Multiple radars in the same environment need coexistence planning |

Consult the applicable standard and a qualified assessor for safety integrity and validation obligations.

### Part 11: Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Radar ghost targets behind walls or at doubled range | Multipath reflections | Doppler/map consistency checks, track confirmation, ignore targets beyond known boundaries |
| Radar reports many static points but misses small plastic objects | Low RCS | Combine with LiDAR, camera, or ultrasonic for non-metallic obstacles |
| Radar range accurate, angle noisy | Antenna calibration error, low SNR, array coupling | Recalibrate channels, average, increase integration time |
| Radar noise floor rises intermittently | Interference from another radar | Chirp randomization, interference mitigation, spatial separation |
| Radar detections vanish after bumper installation | Radome attenuation or detuning | Redesign the cover per radar specification, recalibrate with the final cover |
| Radar ego-velocity unstable | Too few static detections, narrow FOV | Use wider FOV, robust fit, fuse with IMU/wheel odometry |
| Ultrasonic range jumps or reads zero | Timeout mapped to a number, crosstalk, ring-down not elapsed | Explicit status codes, sequence firing, enforce inter-measurement delay |
| Ultrasonic range scales with ambient temperature | No temperature compensation | Add a temperature sensor and compensate |
| Ultrasonic misses a wall at an angle | Specular reflection | Add sensors at different angles, reduce mounting angle to the surface |
| Ultrasonic detects the floor | Beam too wide or mount too low | Tilt up, narrow the beam with a shroud, limit the minimum range gate |
| Ultrasonic false triggers when motors run | Electrical or acoustic noise | Shield cabling, filter supplies, add acoustic isolation |
| No data on the network or bus | IP/subnet mismatch, CAN bitrate mismatch, QoS mismatch | Verify configuration, bitrates, and ROS 2 QoS (best effort vs reliable) |
| Dropped radar frames | Insufficient bandwidth or CPU for raw data | Reduce frame rate, use on-sensor processing, dedicated NIC |

#### Diagnostic Practices

- For radar, record raw or range-Doppler data from a static corner reflector at several known distances to verify range scale, noise floor, and angle response.
- For ultrasonic sensors, scan a flat hard wall at several distances and angles, and log the echo envelope to inspect ring-down and noise.
- Log timestamps, temperature, and sensor status with every measurement so errors can be correlated offline.
- Validate the whole chain (sensor, driver, timestamps, extrinsics, filters) against a reference sensor in representative environments.

#### Redundancy and Safety Considerations

Radar and ultrasonic sensors both have blind spots: radar for small non-metallic objects and near the antennas, ultrasonic for soft or angled surfaces and beyond a few meters. Safety-relevant perception generally combines modalities with independent failure mechanisms (for example, radar with LiDAR and cameras for long range, ultrasonic with a bumper for the near field). Define plausibility checks (range gates, temporal consistency, map consistency) and a degraded-mode policy such as speed reduction or stop when sensing quality falls below defined thresholds. Safety claims require validation against the applicable standards and an assessor's review.

**Key Points**

- FMCW range resolution is $\delta R=c/(2B)$, maximum range is set by IF sampling and slope, and velocity comes from phase change across chirps, with $v_{max}=\lambda/(4T_{PRI})$.
- Radar return power falls as $R^{-4}$ for point targets, and RCS depends heavily on material and aspect, so small non-metallic objects can be invisible.
- Angular resolution comes from array aperture, and MIMO virtual arrays multiply the effective element count.
- Doppler enables radar-only ego-velocity estimation, static-clutter separation, and micro-Doppler classification.
- Ultrasonic range is $R=c_s t/2$ with $c_s$ varying about 0.6 m/s per °C, so temperature compensation is mandatory for accuracy.
- Ultrasonic beams are wide (tens of degrees), blind close to the transducer, and sensitive to surface angle and absorption, and multi-sensor arrays need sequencing or coding to avoid crosstalk.
- Combine radar and ultrasonic sensing with LiDAR and cameras, because their failure modes are largely independent.

**Conclusion**

Radar and ultrasonic sensing provide ranging that is robust where optical sensors struggle: radar through weather, darkness, and long distances with direct velocity measurement, and ultrasonics as a low-cost near-field detector for hard and transparent surfaces. Effective use depends on matching waveform, bandwidth, and aperture (or transducer, frequency, and beam pattern) to the task, calibrating against temperature, mounting, and cover effects, and processing detections with clutter rejection, tracking, and artifact-aware filtering. Robust robotic systems integrate these sensors into a multi-modal architecture with explicit diagnostics and degraded-mode behavior.

**Related Topics**

- FMCW radar signal processing: windowing, CFAR variants, and MIMO waveform design
- Imaging radar and 4D radar point cloud perception
- Radar odometry, radar SLAM, and radar-inertial state estimation
- Micro-Doppler analysis for gait and activity classification
- Radar-camera-LiDAR sensor fusion and extrinsic calibration
- Phased-array ultrasonics and air-coupled ultrasonic imaging
- Time-of-flight depth cameras and structured light
- Antenna design, radome materials, and electromagnetic compatibility
- Acoustic sensing: microphone arrays and sound source localization
- Functional safety for perception: ISO 13849, IEC 61508, ISO 26262, ISO 21448
- Sensor time synchronization and multi-sensor data logging