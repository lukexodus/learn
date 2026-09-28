## Beamforming and Sound Source Localization


### Overview

Beamforming and sound source localization (SSL) are the two core spatial-audio-processing tasks that turn raw multi-channel microphone signals into actionable directional information for a robot: SSL estimates *where* a sound originates (direction of arrival, and sometimes distance), while beamforming uses knowledge of direction (assumed or estimated) to spatially filter the signal, boosting a source of interest while suppressing interference and noise arriving from other directions. In practice these two tasks are tightly coupled — many pipelines alternate or jointly optimize localization and beamforming in a feedback loop.

### Physical Basis: Why Spatial Filtering Works

A sound wave arriving from a far-field direction reaches spatially separated microphones at different times, producing measurable **inter-channel time delays (TDOA)** and corresponding **phase differences** across frequency. This spatial diversity is the raw signal exploited by both SSL and beamforming:

- SSL estimates the direction from the *pattern* of these delays/phases across the array.
- Beamforming exploits *known or assumed* delays to align (and thus coherently combine) signal energy from one specific direction, while causing signals from other directions to combine less coherently (partially cancelling).

**Far-field plane-wave model**: For a source far enough that wavefronts are approximately planar across the array, the steering vector for direction $\theta$ and frequency $f$ is:

$$\mathbf{d}(\theta, f) = \left[e^{-j2\pi f \tau_1(\theta)}, e^{-j2\pi f \tau_2(\theta)}, \ldots, e^{-j2\pi f \tau_M(\theta)}\right]^T$$

where $\tau_m(\theta)$ is the propagation delay to microphone $m$ relative to a reference point, given array geometry and assumed direction $\theta$. This steering vector underlies both classical DOA estimation (matching observed cross-spectra against candidate steering vectors) and beamformer weight design (steering a beam toward a chosen $\theta$).

### Sound Source Localization Methods

#### Time Difference of Arrival (TDOA) via GCC-PHAT

The **Generalized Cross-Correlation with Phase Transform** is the most widely used baseline for pairwise TDOA estimation:

$$R_{PHAT}(\tau) = \int_{-\infty}^{\infty} \frac{X_1(f) X_2^*(f)}{|X_1(f) X_2^*(f)|} \, e^{j2\pi f\tau} \, df$$

The phase-transform whitening flattens the magnitude spectrum of the cross-correlation, sharpening the correlation peak under reverberant conditions relative to unweighted cross-correlation — the main reason GCC-PHAT remains a standard baseline despite being decades old.

**Key Points**

- A single microphone pair constrains the source to lie on a hyperboloid of constant TDOA; at least 3 non-collinear microphones (in 2D) or 4 non-coplanar microphones (in 3D) are needed to fully resolve a unique source location via geometric intersection of multiple TDOA constraint surfaces, though most robotic systems use more microphones for redundancy and robustness.

#### Steered Response Power (SRP-PHAT)

Rather than resolving individual pairwise TDOAs and combining geometrically, SRP-PHAT scans a grid of candidate source positions, computes the PHAT-weighted cross-correlation contribution from every microphone pair at each candidate, and sums them into an accumulated **steered response power map**; the position with maximum accumulated power is the DOA/location estimate.

$$P_{SRP}(\mathbf{q}) = \sum_{i=1}^{M}\sum_{j>i}^{M} R_{PHAT}^{(i,j)}\left(\tau_{ij}(\mathbf{q})\right)$$

**Key Points**

- More robust to noise and moderate reverberation than single-pair TDOA because it aggregates evidence across all microphone pairs simultaneously.
- Computationally more expensive due to the grid search — coarse-to-fine or hierarchical search strategies are common to make this tractable on embedded robotic compute.

#### Subspace-Based Methods: MUSIC

**MUltiple SIgnal Classification** performs eigendecomposition of the spatial covariance matrix $\mathbf{R}_{xx}$ into a signal subspace (spanned by the largest eigenvalues, assumed to correspond to source directions) and a noise subspace (remaining eigenvalues). The DOA estimate is obtained by scanning candidate steering vectors and finding those most orthogonal to the noise subspace:

$$P_{MUSIC}(\theta) = \frac{1}{\mathbf{d}(\theta)^H \mathbf{E}_n \mathbf{E}_n^H \mathbf{d}(\theta)}$$

where $\mathbf{E}_n$ contains the noise-subspace eigenvectors. Peaks in $P_{MUSIC}(\theta)$ indicate estimated source directions.

**Key Points**

- Offers higher angular resolution than GCC/SRP-based methods, including separating closely spaced sources, but requires an accurate estimate of the number of active sources and is more sensitive to steering vector model mismatch (calibration error, near-field violations, coherent multipath) than correlation-based methods.

#### Learning-Based DOA Estimation

CNN/CRNN architectures operating on multi-channel spectrograms, GCC-PHAT feature maps, or eigenvalue-based spatial features have become a common complement or alternative to classical DSP-based SSL, often improving robustness in low-SNR, high-reverberation, or multi-source scenes at the cost of requiring training data representative of the deployment acoustic environment. [Inference: an active and fast-moving research area; specific architecture claims should be verified against current literature before being treated as best practice.]

### Beamforming Techniques

#### Delay-and-Sum (DAS)

$$y[n] = \sum_{m=1}^{M} w_m\, x_m\!\left[n - \hat\tau_m(\theta_0)\right], \quad w_m = \frac{1}{M}$$

Time-aligns each channel to a chosen look direction $\theta_0$ and sums. Simple and cheap, but its spatial selectivity (main-lobe narrowness and sidelobe suppression) is fundamentally limited by array aperture relative to wavelength — long wavelengths (low frequencies) are poorly discriminated by physically small arrays.

#### Minimum Variance Distortionless Response (MVDR)

Adaptively weights channels to minimize total output power (noise + interference) while enforcing unity gain toward the look direction:

$$\mathbf{w}_{MVDR} = \frac{\mathbf{R}_n^{-1}\mathbf{d}(\theta_0)}{\mathbf{d}(\theta_0)^H \mathbf{R}_n^{-1}\mathbf{d}(\theta_0)}$$

**Key Points**

- Requires an estimate of the noise-plus-interference spatial covariance matrix $\mathbf{R}_n$, typically obtained from time/frequency segments where the target is assumed inactive — estimation quality directly limits achievable performance.
- Provides substantially stronger interference/noise suppression than DAS when $\mathbf{R}_n$ is well-estimated, particularly for suppressing spatially coherent interferers (e.g., a specific competing talker) rather than just diffuse noise.

#### Generalized Sidelobe Canceller (GSC)

An algebraically equivalent, computationally cheaper realization of the MVDR/LCMV (linearly constrained minimum variance) beamformer, restructured into: (1) a fixed DAS-like beamformer toward the target, (2) a **blocking matrix** that removes the target signal to produce reference noise-only signals, and (3) an adaptive filter that subtracts the estimated interference from the fixed-beamformer output. Its adaptive stage uses standard adaptive-filtering algorithms (e.g., NLMS), making it attractive for real-time embedded implementation where direct matrix inversion (as in explicit MVDR) is costly per frame.

```mermaid
flowchart TD
    A[Multi-channel Input] --> B[Fixed Beamformer - DAS toward target]
    A --> C[Blocking Matrix - cancels target, passes interference]
    C --> D[Adaptive Filter - e.g. NLMS]
    B --> E[Summing Junction]
    D --> E
    E --> F[Enhanced Output Signal]
```

#### Linearly Constrained Minimum Variance (LCMV)

A generalization of MVDR that allows multiple simultaneous linear constraints (e.g., unity gain toward the target *and* nulls toward one or more known interferer directions), useful when interferer locations are known or estimated via SSL and explicit suppression (not just statistical minimization) is desired.

### Coupling SSL and Beamforming in Practice

**Key Points**

- **Localize-then-beamform**: The most common architecture — run SSL (GCC-PHAT/SRP-PHAT/MUSIC/learned) to estimate DOA, then steer a beamformer (DAS/MVDR/GSC) toward that direction. Errors in the DOA estimate directly degrade beamformer output quality, since the steering vector assumption becomes mismatched.
- **Joint/iterative refinement**: Some systems iterate — an initial beamformed estimate improves SNR for a refined DOA estimate, which in turn improves the beamformer, converging over a few iterations; useful in low-SNR or reverberant conditions where single-pass SSL is unreliable. [Inference: specific convergence behavior is implementation- and condition-dependent.]
- **Tracking over time**: Because robots and/or sound sources move, a single-frame DOA estimate is typically smoothed via a Kalman filter or particle filter across frames, and the beamformer steering direction is updated from the tracked (filtered) estimate rather than the raw per-frame estimate, improving temporal stability of the beamformer output.

```mermaid
flowchart LR
    A[Multi-channel Mic Input] --> B[Per-frame DOA Estimation]
    B --> C[Temporal Tracking - Kalman / Particle Filter]
    C --> D[Steering Direction]
    D --> E[Beamformer - DAS / MVDR / GSC]
    A --> E
    E --> F[Enhanced Signal Output]
    F --> G[ASR / Speaker Verification / Command Parsing]
    F -.refines.-> B
```

### Practical Example: DAS Beamforming Implementation (Python, conceptual)

```python
import numpy as np

def das_beamform(mic_signals, mic_positions, doa_deg, fs, sound_speed=343.0):
    """
    mic_signals: array of shape (num_mics, num_samples)
    mic_positions: array of shape (num_mics, 2) or (num_mics, 3), meters
    doa_deg: assumed direction of arrival in degrees (azimuth, far-field)
    """
    num_mics, num_samples = mic_signals.shape
    theta = np.radians(doa_deg)
    # Unit vector pointing toward the assumed source direction
    direction = np.array([np.cos(theta), np.sin(theta)])

    # Per-microphone delay relative to array centroid (far-field approx)
    centroid = mic_positions.mean(axis=0)
    relative_pos = mic_positions - centroid
    delays_sec = -(relative_pos[:, :2] @ direction) / sound_speed
    delay_samples = delays_sec * fs

    output = np.zeros(num_samples)
    for m in range(num_mics):
        shifted = np.roll(mic_signals[m], int(round(delay_samples[m])))
        output += shifted
    return output / num_mics
```

**Key Points**

- This uses `np.roll` with integer sample shifts for clarity; production implementations typically apply fractional-sample delay via frequency-domain phase shifts (multiplying by $e^{-j2\pi f \tau_m}$) or fractional-delay FIR filters, since integer-sample-only alignment introduces quantization error in the steering delay, especially for arrays with small inter-microphone spacing sampled at moderate rates.
- The far-field approximation used here (delay depends only on direction, not distance) breaks down for near-field sources relative to array aperture, requiring a near-field/spherical-wave model instead for accurate steering.

### Performance Metrics

**Key Points**

- **DOA estimation error**: Typically reported in degrees (mean absolute error) between estimated and ground-truth source angle across test conditions.
- **Beamformer output SNR / SINR gain**: Improvement in signal-to-noise or signal-to-interference-plus-noise ratio relative to a single reference microphone.
- **Perceptual/ASR-oriented metrics**: Word error rate (WER) after beamforming, or intelligibility/quality metrics such as PESQ or STOI, are common when the ultimate downstream goal is speech recognition or human-perceived audio quality rather than raw SNR.
- Reported numeric performance for any specific algorithm/dataset combination varies substantially with room acoustics, source-array distance, and noise type, so cross-paper comparisons should be treated cautiously without matched evaluation conditions. [Inference]

### Related Topics

- Microphone Array Geometry and Spatial Aliasing Constraints
- Sound Source Separation via Independent Component Analysis and Deep Masking
- Ego-Noise Suppression for Mobile and Legged Robots
- Kalman and Particle Filtering for Acoustic Source Tracking
- Dereverberation Techniques (e.g., WPE) for Robotic ASR Front-Ends
- Real-Time Embedded DSP Architectures for Adaptive Beamforming
- HRTF-Based Binaural Localization for Humanoid Platforms