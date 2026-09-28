## Microphone Arrays for Robotic Audition


### Overview

Robotic audition is the field concerned with giving robots the ability to perceive, localize, and interpret sound in the same way computer vision gives them the ability to perceive scenes. Microphone arrays — multiple spatially distributed microphones sampled synchronously — are the core sensing hardware enabling this, supporting sound source localization (SSL), sound source separation (SSS), speech enhancement, and downstream automatic speech recognition (ASR) in the presence of ego-noise, reverberation, and multiple simultaneous talkers.

### Why Arrays Instead of a Single Microphone

**Key Points**

- A single microphone captures a mixed, monaural signal with no directional information — source direction and distance cannot be recovered from amplitude/spectral content alone without strong priors.
- Multiple microphones enable **spatial filtering**: because sound arrives at each element at a slightly different time (or phase), the spatial arrangement can be exploited to boost signals from one direction while attenuating others (beamforming), and to estimate the direction of arrival (DOA) via inter-microphone time or phase differences.
- Robots specifically must contend with **ego-noise** (motor whine, fan noise, joint actuation) originating close to or on the platform itself, which single-microphone noise suppression handles poorly since ego-noise is often non-stationary and correlates with robot motion; array-based spatial filtering combined with reference-channel ego-noise models is a standard mitigation approach in the robotic audition literature. [Inference: exact mitigation architecture varies by platform and paper.]

### Array Geometry

**Common Configurations**

- **Linear array**: Microphones along a single axis; simplest to analyze but suffers from front-back ambiguity (a source in front produces the same inter-channel delay pattern as a mirrored source behind), and only resolves azimuth in the plane containing the array.
- **Circular/planar array**: Microphones arranged around a ring or in a 2D plane (e.g., on a robot's "head" or a tabletop smart-speaker style unit); resolves 360° azimuth without front-back ambiguity, common on humanoid and social robots.
- **Spherical array**: Microphones distributed over a 3D sphere (sometimes around a rigid or open baffle); enables full 3D DOA estimation (azimuth + elevation) and is the geometry of choice for spherical harmonic (Ambisonics-style) beamforming.
- **Distributed/ad hoc arrays**: Microphones placed non-uniformly across a robot's body (e.g., embedded in different chassis locations) or even across multiple robots; requires more complex calibration since inter-microphone geometry may not be a simple closed form.

**Design Constraints**

- **Spatial aliasing**: To avoid ambiguous DOA estimates, microphone spacing $d$ should satisfy $d \le \lambda_{min}/2$, where $\lambda_{min}$ is the wavelength of the highest frequency of interest. For speech (up to ~8 kHz for wideband intelligibility), this constrains typical spacings to roughly 2 cm or less for full-bandwidth alias-free operation; wider spacing trades high-frequency alias-free range for greater low-frequency DOA resolution (since low frequencies need a longer baseline to produce a measurable inter-channel delay).
- **Array aperture vs. resolution**: A larger overall array size improves angular resolution at low frequencies but increases physical footprint — a practical trade-off on space-constrained robot platforms (drones, small mobile bases).

```mermaid
flowchart LR
    A[Sound Source] -->|Direct Path| M1[Mic 1]
    A -->|Direct Path, delayed| M2[Mic 2]
    A -->|Direct Path, delayed| M3[Mic 3]
    A -->|Direct Path, delayed| M4[Mic 4]
    M1 --> S[Synchronized ADC Capture]
    M2 --> S
    M3 --> S
    M4 --> S
    S --> D[DOA Estimation]
    S --> B[Beamforming]
    B --> E[Enhanced Signal]
    E --> R[ASR / Downstream Task]
    D --> R
```

### Sound Source Localization (SSL) Methods

#### Time Difference of Arrival (TDOA)

Estimates the delay between a source's arrival at two microphones via cross-correlation, most commonly the **Generalized Cross-Correlation with Phase Transform (GCC-PHAT)**:

$$R_{PHAT}(\tau) = \int_{-\infty}^{\infty} \frac{X_1(f) X_2^*(f)}{|X_1(f) X_2^*(f)|} e^{j 2\pi f \tau} df$$

where $X_1(f)$ and $X_2(f)$ are the Fourier transforms of the two microphone signals. The PHAT weighting whitens the cross-spectrum, which improves peak sharpness under reverberation compared to plain cross-correlation — a key reason GCC-PHAT is a de facto standard baseline in robotic audition SSL pipelines.

**Key Points**

- With a known array geometry, DOA is recovered from the estimated TDOA between microphone pairs via geometric (e.g., closed-form least-squares or spherical intersection) methods.
- Robustness degrades in high reverberation and low SNR; multi-pair estimates are typically fused (e.g., via a steered-response power map) to improve robustness over any single pair.

#### Steered Response Power (SRP-PHAT)

Extends GCC-PHAT to full-array localization by scanning a grid of candidate source locations and summing PHAT-weighted cross-correlations across all microphone pairs, selecting the location that maximizes accumulated response power. More computationally expensive than pairwise TDOA but more robust in multi-source and reverberant conditions, making it a common choice for offline or moderately powered onboard processing.

#### Subspace Methods (MUSIC)

**MUltiple SIgnal Classification (MUSIC)** decomposes the spatial covariance matrix of the array into signal and noise subspaces, then searches for steering vectors most orthogonal to the noise subspace to identify source directions. Provides high angular resolution, including for closely spaced sources, at the cost of requiring an accurate estimate of the number of sources and being more sensitive to model mismatch (near-field effects, microphone gain/phase mismatch) than GCC-based methods.

#### Learning-Based DOA Estimation

Neural network approaches (typically CNNs or CRNNs operating on multi-channel spectrograms, GCC-PHAT features, or raw waveforms) have become a standard alternative/complement to classical DSP methods, particularly for robustness in high-noise, high-reverberation, or multi-source scenes. [Inference: this is an active research area; specific architectures and their comparative performance change frequently and should be verified against current literature for any given deployment claim.]

### Beamforming Techniques

**Delay-and-Sum (DAS) Beamforming**

The simplest spatial filter: signals from each microphone are time-aligned (delayed) according to the assumed source direction, then summed, coherently reinforcing the target direction while causing partial cancellation of off-axis (uncorrelated) noise.

$$y[n] = \sum_{m=1}^{M} w_m \, x_m[n - \tau_m]$$

where $\tau_m$ is the steering delay for microphone $m$ and $w_m$ is typically $1/M$ for plain DAS.

**Key Points**

- Simple, low computational cost, but limited noise/interference suppression, especially for closely spaced arrays at low frequencies (narrow effective aperture relative to wavelength).

**Minimum Variance Distortionless Response (MVDR)**

An adaptive beamformer that minimizes output noise/interference power subject to a unity-gain constraint in the target direction:

$$\mathbf{w}_{MVDR} = \frac{\mathbf{R}_n^{-1} \mathbf{d}}{\mathbf{d}^H \mathbf{R}_n^{-1} \mathbf{d}}$$

where $\mathbf{R}_n$ is the noise spatial covariance matrix and $\mathbf{d}$ is the steering vector toward the target. Provides substantially better interference rejection than DAS when the noise covariance can be estimated accurately, at higher computational and implementation complexity.

**Generalized Sidelobe Canceller (GSC)**

An equivalent, more computationally efficient adaptive structure to MVDR, decomposing the beamformer into a fixed (DAS-like) branch and an adaptive interference-cancelling branch — commonly used in real-time embedded robotic audition systems due to its lower per-sample compute cost relative to direct covariance-matrix-inversion approaches.

### Sound Source Separation

For overlapping speech (e.g., multiple people speaking simultaneously near a robot), separation methods layered atop or integrated with the array pipeline include:

- **Independent Component Analysis (ICA)**: Blind source separation assuming statistical independence of sources; effective for determined or overdetermined cases (microphones ≥ sources).
- **Geometric/spatial beamforming-based separation**: Using DOA estimates to steer independent beams at each identified source.
- **Deep learning separation (e.g., mask-based time-frequency approaches)**: Neural networks estimate time-frequency masks or direct waveform separations per source, often combined with spatial (array) features as auxiliary input. [Inference: rapidly evolving subfield; specific model families should be verified against current publications.]

### Practical Robotic Audition Software Frameworks

**HARK (Honda Research Institute Japan Audition for Robots with Kyoto University)** is a widely cited open-source robotic audition middleware providing modular GCC-PHAT/MUSIC-based localization, GSC/DAS beamforming, and separation nodes integrable with ROS. [Unverified: current maintenance status, exact supported ROS versions, and feature completeness should be checked directly against the project's current documentation/repository before being cited as current capability, since open-source robotics tooling status changes over time.]

**ODAS (Open embeddeD Audition System)** is another commonly referenced open-source library targeting embedded/low-power SSL, tracking, and beamforming, designed for integration with small microphone arrays (e.g., ReSpeaker-style boards) on platforms like Raspberry Pi. [Unverified: verify current repository activity and API before deployment.]

### Practical Example: GCC-PHAT DOA Estimation (Python, conceptual)

```python
import numpy as np

def gcc_phat(sig, ref, fs, max_tau=None, interp=16):
    n = sig.shape[0] + ref.shape[0]
    SIG = np.fft.rfft(sig, n=n)
    REF = np.fft.rfft(ref, n=n)
    R = SIG * np.conj(REF)
    # PHAT weighting: normalize by magnitude (avoid div-by-zero with epsilon)
    R /= (np.abs(R) + 1e-15)
    cc = np.fft.irfft(R, n=(interp * n))
    max_shift = int(interp * n / 2)
    if max_tau:
        max_shift = min(int(interp * fs * max_tau), max_shift)
    cc = np.concatenate((cc[-max_shift:], cc[:max_shift + 1]))
    shift = np.argmax(np.abs(cc)) - max_shift
    tau = shift / float(interp * fs)
    return tau  # estimated time delay in seconds between sig and ref

# Example usage with two mic channels sampled at fs
# tau = gcc_phat(mic1_signal, mic2_signal, fs=16000, max_tau=0.0005)
# DOA angle recovered via: theta = arcsin(tau * speed_of_sound / mic_spacing)
```

**Key Points**

- The `max_tau` parameter bounds the search window to the physically plausible delay range given microphone spacing and the speed of sound (~343 m/s at room temperature), which both speeds up the search and rejects implausible correlation peaks from reverberant reflections.
- Converting TDOA $\tau$ to DOA angle $\theta$ for a simple two-microphone linear array uses $\theta = \arcsin(\tau \cdot c / d)$, where $c$ is the speed of sound and $d$ is the inter-microphone spacing; this simple far-field model breaks down for near-field sources relative to the array aperture.

### System-Level Pipeline for Robotic Audition

```mermaid
flowchart TD
    A[Multi-channel Mic Array Capture] --> B[Synchronization / ADC Sampling]
    B --> C[Ego-noise Suppression]
    C --> D[DOA Estimation - GCC-PHAT / SRP-PHAT / MUSIC / Learned]
    D --> E[Beamforming - DAS / MVDR / GSC toward Estimated DOA]
    E --> F[Source Separation - if multiple sources]
    F --> G[Speech Enhancement / Dereverberation]
    G --> H[ASR / Speaker ID / Command Interpretation]
    D --> I[Sound Source Tracking - e.g. Kalman / Particle Filter over time]
    I --> J[Robot Behavior - e.g. gaze/head orientation toward speaker]
```

### Integration Considerations for Robotic Platforms

**Key Points**

- **Synchronization**: All array channels must be sampled from a common clock; USB multichannel audio interfaces or dedicated array boards (which multiplex channels through a single ADC/codec with shared clocking) are standard solutions to avoid inter-channel timing drift that would corrupt TDOA estimates.
- **Mounting and self-occlusion**: The robot's own body (head, chassis) can occlude or reflect sound reaching certain array elements, distorting the assumed free-field steering vectors; some systems incorporate head-related transfer function (HRTF) or platform-specific calibration to compensate. [Inference: necessity and approach depend heavily on specific robot morphology.]
- **Real-time compute budget**: Beamforming and DOA estimation are typically run per short-time frame (e.g., 10–30 ms with overlap), constraining algorithm choice on embedded/low-power robotic compute; MVDR's covariance inversion is more expensive per frame than DAS or GSC, influencing platform-dependent method selection.
- **Sound source tracking over time**: A single-frame DOA estimate is often noisy; combining sequential estimates via a Kalman filter or particle filter yields temporally consistent tracking of a moving speaker, which is standard practice for robots that must maintain attention on (e.g., visually orient toward) an ongoing talker.

### Related Topics

- Speech Enhancement and Dereverberation for Robotic ASR
- Ego-Noise Suppression Using Reference Microphones and Motor Models
- HRTF-Based Binaural Sound Localization for Humanoid Robots
- Sensor Fusion of Audio and Vision for Speaker Tracking
- Kalman/Particle Filtering for Multi-Target Acoustic Tracking
- Embedded DSP/FPGA Implementation of Real-Time Beamformers
- Deep Learning-Based Multi-Channel Speech Separation