## Order Tracking for Variable Speed Machinery

### Overview

Order tracking is a signal processing technique that resamples vibration data from the time domain into the **angle domain**, converting frequency-domain analysis into **order-domain analysis**, where frequencies are expressed as multiples ("orders") of shaft rotational speed rather than as fixed values in Hz. This is essential for machinery operating at variable or fluctuating speeds (e.g., during startup, shutdown, or continuously variable operation), where fault-related frequencies — which scale directly with shaft speed — would otherwise smear across a wide frequency band in a conventional FFT, making standard frequency-domain diagnostics such as envelope analysis (a demodulation technique for bearing fault detection) and cepstrum analysis (a technique for harmonic and sideband family detection) unreliable without this preprocessing step.

### Motivation: Why Fixed-Frequency Analysis Fails Under Variable Speed

Bearing fault characteristic frequencies (BPFO, BPFI, BSF, FTF) and gear mesh frequencies are all directly proportional to shaft rotational speed $f_r$. Under constant speed, these appear as sharp, stationary peaks in an FFT. Under variable speed, however, each of these frequencies shifts continuously over time, so a long-duration FFT computed in the time domain smears this energy across a wide frequency range rather than concentrating it at a single sharp peak. This smearing:

- Reduces detectability of fault-related peaks against background noise.
- Distorts amplitude information used for severity trending.
- Prevents reliable use of the resonance-demodulation techniques and rahmonic family analysis, both of which assume a fixed relationship between fault frequency and quefrency/sideband spacing.

Order tracking resolves this by resampling the vibration signal so that a fixed number of samples occur per shaft revolution, regardless of instantaneous speed. In this angle-domain representation, fault-related components that scale with shaft speed become **stationary** (fixed order), restoring the sharp peaks a standard FFT-based analysis pipeline requires.

### Orders and the Angle Domain

An **order** is defined as a frequency normalized by instantaneous shaft speed:

$$\text{Order} = \frac{f}{f_r}$$

where $f$ is a frequency component and $f_r$ is the instantaneous shaft rotational frequency. A component at 3.5 times shaft speed is referred to as "order 3.5" regardless of the absolute shaft speed at any given moment; under order tracking, this component appears as a fixed peak at 3.5 in the order spectrum, whether the shaft is running at 1000 RPM or 3000 RPM.

### Order Tracking Pipeline

```mermaid
flowchart TD
    A[Time-Domain Vibration Signal] --> B[Tachometer / Shaft Encoder Signal]
    B --> C[Extract Instantaneous Phase / Angle vs Time]
    A --> D[Interpolate Vibration Signal onto Angle Axis]
    C --> D
    D --> E[Resample at Constant Angular Increment]
    E --> F[Angle-Domain Signal: Constant Samples per Revolution]
    F --> G[FFT with Respect to Angle]
    G --> H[Order Spectrum]
    H --> I[Compare Peaks to Known Fault Orders]
```

### Methods of Order Tracking

**Key Points**

- **Hardware-based order tracking**: A tachometer or shaft encoder directly triggers analog-to-digital sampling at fixed angular increments, producing an inherently constant-samples-per-revolution signal without requiring post-processing resampling. Requires dedicated hardware synchronized to the shaft.
- **Computed order tracking (COT)**: The vibration signal is sampled at a constant time interval as usual, and a separate tachometer signal is recorded simultaneously. The instantaneous phase is extracted from the tachometer signal (e.g., via zero-crossing detection or phase-locked loop tracking), and the vibration signal is then interpolated onto a constant-angle-increment axis in post-processing. This is the most common approach in modern digital systems since it requires no specialized real-time hardware.
- **Tachometer-less (blind) order tracking**: When no tachometer signal is available, shaft speed is estimated directly from the vibration signal itself, typically by tracking a dominant, known order (such as the 1X shaft speed peak) through a time-frequency representation like the STFT or wavelet transform. This is inherently less robust, since it depends on correctly identifying and continuously tracking the right spectral ridge.

### Computed Order Tracking: Detailed Steps

1. **Acquire synchronized signals**: Record the vibration signal $x(t)$ and a tachometer pulse signal simultaneously at a constant sampling rate.
2. **Extract phase information**: Detect tachometer pulse times (typically one or more pulses per revolution) and interpolate to obtain a continuous instantaneous phase (or equivalently, cumulative shaft angle) $\theta(t)$ as a function of time.
3. **Define a constant-angle-increment axis**: Choose a desired angular resolution (e.g., 1024 samples per revolution) and generate the corresponding target angle values $\theta_k = k \cdot \Delta\theta$.
4. **Interpolate the vibration signal**: For each target angle $\theta_k$, find the corresponding time $t_k$ (by inverting $\theta(t)$, typically via spline interpolation), then interpolate $x(t)$ at $t_k$ to obtain the resampled angle-domain signal $x[\theta_k]$.
5. **Compute the order spectrum**: Apply an FFT to the resampled angle-domain signal, producing a spectrum where the x-axis is in orders rather than Hz.

### Practical Implementation (Python)

```python
import numpy as np
from scipy.interpolate import interp1d
from scipy.fft import fft, fftfreq

def extract_phase_from_tach(tach_signal, fs, pulses_per_rev=1):
    """
    Extract cumulative shaft angle (in revolutions) from a tachometer
    pulse train via zero-crossing / rising-edge detection.
    """
    threshold = (np.max(tach_signal) + np.min(tach_signal)) / 2
    above = tach_signal > threshold
    rising_edges = np.where(np.diff(above.astype(int)) == 1)[0]

    pulse_times = rising_edges / fs
    # Cumulative revolutions at each pulse
    revs_at_pulse = np.arange(len(pulse_times)) / pulses_per_rev

    # Interpolate to get continuous angle (in revolutions) vs time
    time_axis = np.arange(len(tach_signal)) / fs
    angle_interp = interp1d(
        pulse_times, revs_at_pulse,
        kind='linear', fill_value='extrapolate'
    )
    return angle_interp(time_axis), time_axis


def computed_order_tracking(vib_signal, tach_signal, fs,
                             samples_per_rev=1024, pulses_per_rev=1):
    """
    Resample a vibration signal into the angle domain using a
    simultaneously recorded tachometer signal.
    """
    angle_vs_time, time_axis = extract_phase_from_tach(
        tach_signal, fs, pulses_per_rev
    )

    total_revs = angle_vs_time[-1] - angle_vs_time[0]
    n_samples = int(total_revs * samples_per_rev)
    target_angles = np.linspace(angle_vs_time[0], angle_vs_time[-1], n_samples)

    # Invert angle-vs-time to get time-vs-angle, then interpolate signal
    time_vs_angle = interp1d(
        angle_vs_time, time_axis,
        kind='cubic', fill_value='extrapolate'
    )
    target_times = time_vs_angle(target_angles)

    signal_interp = interp1d(
        time_axis, vib_signal,
        kind='cubic', fill_value='extrapolate'
    )
    angle_domain_signal = signal_interp(target_times)

    return angle_domain_signal, samples_per_rev


def order_spectrum(angle_domain_signal, samples_per_rev):
    """
    Compute the order spectrum from an angle-domain (resampled) signal.
    """
    N = len(angle_domain_signal)
    spectrum = np.abs(fft(angle_domain_signal))[:N // 2] * 2 / N
    orders = fftfreq(N, d=1 / samples_per_rev)[:N // 2]
    return orders, spectrum

# Example usage
# angle_signal, spr = computed_order_tracking(vib, tach, fs=25600, samples_per_rev=1024)
# orders, spectrum = order_spectrum(angle_signal, spr)
```

[Inference] The choice of `samples_per_rev` (angular resolution) trades off against the highest order of interest: to avoid aliasing, the Nyquist criterion in the order domain requires `samples_per_rev` to be at least twice the highest order to be resolved, analogous to the standard sampling theorem in the time domain.

### Applications in Predictive Maintenance

- **Startup/shutdown transient analysis**: Order tracking allows fault-related components to be analyzed cleanly during speed ramps, when machinery often passes through resonant critical speeds and generates the most diagnostically rich transient behavior.
- **Wind turbine and variable-speed drive diagnostics**: Wind turbines and variable-frequency-drive-controlled motors rarely operate at a single fixed speed, making order tracking a prerequisite for reliable bearing and gearbox fault detection in these applications.
- **Enabling downstream frequency-domain techniques**: Once resampled into the order domain, standard tools such as envelope analysis, cepstrum analysis, and synchronous averaging can be applied as though the machine were running at constant speed, since fault-related orders are now stationary.
- **Torsional vibration analysis**: Order tracking is also used in analyzing torsional (rotational) vibration for driveline and coupling diagnostics, where speed fluctuation is often significant and central to the phenomenon being studied.

### Order Tracking vs. Fixed-Frequency Analysis

| Aspect | Order-Domain Analysis | Fixed-Frequency (Hz) Analysis |
| --- | --- | --- |
| Applicability | Variable and constant speed | Constant speed only (or very narrow speed range) |
| Fault peak behavior under speed variation | Stationary (fixed order) | Smeared across a frequency band |
| Required additional hardware/data | Tachometer or shaft encoder signal (or blind estimation) | None beyond the vibration sensor |
| Compatibility with envelope/cepstrum analysis | Full compatibility after resampling | Degraded under variable speed |

### Limitations

- Requires an accurate tachometer or encoder signal (or a reliable blind speed-estimation method); errors in phase extraction propagate directly into distortion of the order spectrum.
- Interpolation introduces some smoothing and can slightly attenuate very high-order (high-frequency-equivalent) content, particularly if the chosen angular resampling rate is not sufficiently high relative to the highest order of interest.
- Rapid speed transients (very fast acceleration/deceleration) can challenge the accuracy of phase interpolation between tachometer pulses, especially with coarse pulses-per-revolution counts.
- [Inference] Blind (tachometer-less) order tracking is generally considered less reliable than hardware- or tachometer-based methods, since it depends on correctly and continuously identifying a specific spectral ridge, which can fail if that order is weak, obscured by noise, or crossed by another strong component during the tracked interval.

### Next Steps

- Synchronous (Time) Averaging for Gear and Shaft Fault Isolation
- Torsional Vibration Analysis in Driveline Diagnostics
- Tachometer-less Speed Estimation via Time-Frequency Ridge Tracking
- Combining Order Tracking with Envelope Analysis for Variable-Speed Bearing Diagnostics
- Critical Speed and Resonance Identification During Startup/Shutdown Transients