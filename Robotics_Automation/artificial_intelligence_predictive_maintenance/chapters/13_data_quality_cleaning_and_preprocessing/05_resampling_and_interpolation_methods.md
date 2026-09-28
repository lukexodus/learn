## Resampling and Interpolation Methods


### Overview

Resampling and interpolation methods are techniques used to convert a signal from its original sampling grid to a different, typically more useful, set of sample points — whether to change the sampling rate, align data from multiple sensors onto a common time base, fill short gaps, or restructure a signal onto a non-uniform grid such as the angle domain. In predictive maintenance (PdM), these methods are foundational utilities that underpin several other techniques already established: order tracking's angle-domain resampling, multi-sensor data synchronization's common-timebase alignment, and short-gap interpolation within missing data imputation. This entry consolidates the general mathematical principles, algorithm choices, and practical trade-offs of resampling and interpolation as applied broadly across a PdM signal processing pipeline.

### Motivation: Why Signals Need Resampling

Vibration and sensor data rarely arrive in a form perfectly matched to every downstream analytical need:

- **Rate mismatch between sensors**: A high-frequency accelerometer (25.6 kHz) and a lower-frequency process variable (1 Hz temperature) cannot be directly compared or fused without resampling one or both onto a common time base.
- **Non-uniform sampling from irregular acquisition**: Some acquisition systems produce timestamped but irregularly spaced samples (due to buffering, network jitter, or event-triggered sampling), which most standard signal processing algorithms (FFT, digital filters) assume is not the case, generally requiring uniform sampling.
- **Domain transformation requirements**: Order tracking specifically requires resampling from the time domain to a constant-angle-increment domain, a specialized form of interpolation-based resampling.
- **Rate reduction for storage or computational efficiency**: Downsampling high-frequency raw waveforms to a lower rate for long-term trend storage or coarser visualization, as discussed under scalable storage strategies.
- **Rate increase for finer analysis or alignment precision**: Upsampling (interpolating additional points) to achieve finer time resolution, for instance to more precisely align two signals during cross-correlation-based synchronization.

### Resampling and Interpolation Pipeline

```mermaid
flowchart TD
    A[Original Signal on Source Grid] --> B{Resampling Goal}
    B --> C[Rate Change: Upsampling / Downsampling]
    B --> D[Domain Change: Time to Angle]
    B --> E[Grid Alignment: Irregular to Uniform]
    B --> F[Gap Filling: Short Segment Interpolation]
    C --> G[Anti-Aliasing Filter if Downsampling]
    G --> H[Interpolation / Decimation Algorithm]
    D --> H
    E --> H
    F --> H
    H --> I[Signal on Target Grid]
```

### Interpolation Methods

**Key Points**

- **Nearest-neighbor interpolation**: Assigns each target point the value of the closest source sample; computationally trivial but introduces step-like discontinuities, generally unsuitable for smooth signal reconstruction but occasionally acceptable for categorical or slowly changing data.
- **Linear interpolation**: Connects adjacent source samples with straight line segments; simple, computationally efficient, and adequate for short gaps or gently varying signals, but introduces increasing error for signals with significant curvature or oscillation within the interpolation interval.
- **Polynomial interpolation**: Fits a higher-order polynomial through surrounding points; can better capture curvature than linear interpolation, but is prone to oscillatory overshoot (Runge's phenomenon) when using a single high-order polynomial across many points, which is why piecewise approaches are generally preferred.
- **Cubic spline interpolation**: Fits piecewise cubic polynomials between successive data points, constrained to have continuous first and second derivatives at the joints, providing a smooth, generally well-behaved interpolation that avoids the oscillation issues of high-order global polynomial fitting.
- **Sinc interpolation**: The theoretically ideal interpolation for band-limited signals sampled above the Nyquist rate, based on the sampling theorem; exact reconstruction under ideal conditions, but computationally expensive (in principle requiring an infinite sum, practically requiring a truncated approximation) and mainly used for high-fidelity resampling of a properly band-limited signal.

### Choosing an Interpolation Method

| Method | Computational Cost | Smoothness | Typical PdM Use Case |
| --- | --- | --- | --- |
| Nearest-neighbor | Very low | None (discontinuous) | Rarely used for waveform data; occasionally for categorical/state data |
| Linear | Low | Continuous, not smooth (kinked at joints) | Short-gap filling, coarse alignment of slowly varying process variables |
| Cubic spline | Moderate | Smooth (continuous 1st and 2nd derivatives) | Gap-filling within oscillatory vibration signals, order-tracking angle-domain resampling |
| Sinc / bandlimited | High | Theoretically exact for bandlimited signals | High-fidelity rate conversion where preserving exact frequency content is critical |

[Inference] Cubic spline interpolation is commonly the default choice within PdM signal-processing pipelines (e.g., computed order tracking's angle-domain resampling) specifically because it balances reasonable computational cost against a meaningfully smoother, more physically plausible reconstruction than linear interpolation for the oscillatory nature of vibration signals, without the computational burden of full sinc-based reconstruction.

### Resampling: Changing the Sampling Rate

Resampling to a different, typically uniform, sampling rate combines interpolation with careful attention to frequency-domain effects:

**Upsampling (Increasing Sample Rate)**

Upsampling inserts additional samples between existing ones (conceptually via zero-insertion followed by low-pass filtering, or directly via interpolation), increasing the effective time resolution without adding genuinely new information beyond what the original band-limited signal already contained.

**Downsampling (Decreasing Sample Rate)**

Downsampling reduces the number of samples, which requires careful handling to avoid **aliasing**:

$$f_{alias} = |f_{original} - n \cdot f_{s,new}|$$

Before discarding samples, an **anti-aliasing low-pass filter** must be applied to remove frequency content above the new Nyquist frequency ($f_{s,new}/2$); failing to do so causes high-frequency content to fold back and corrupt the lower-frequency portion of the downsampled signal's spectrum, an error that can be difficult to detect after the fact since aliased content looks like genuine low-frequency signal.

```mermaid
flowchart TD
    A[Original Signal at fs] --> B[Anti-Aliasing Low-Pass Filter: Cutoff at New Nyquist]
    B --> C[Filtered Signal, Band-Limited to New Nyquist]
    C --> D[Decimation: Retain Every Nth Sample]
    D --> E[Downsampled Signal at fs new]
```

### Non-Uniform to Uniform Grid Resampling

When source data is irregularly spaced (due to network jitter, event-triggered acquisition, or asynchronous multi-sensor timestamps as discussed under sensor synchronization), converting to a uniform grid is a prerequisite for most standard signal-processing algorithms:

1. Define a target uniform time (or angle) grid at the desired resolution.
2. For each target grid point, identify the surrounding irregularly-spaced source samples.
3. Apply the chosen interpolation method (commonly linear or cubic spline) to estimate the signal value at each target grid point.
4. Validate that the resulting uniform-grid signal does not introduce spurious frequency content, particularly if the original irregular sampling had significant gaps or jitter.

### Practical Implementation (Python)

```python
import numpy as np
from scipy import signal
from scipy.interpolate import CubicSpline, interp1d

def downsample_with_antialiasing(sig, original_fs, target_fs):
    """
    Downsample a signal with proper anti-aliasing filtering
    to avoid frequency-domain corruption.
    """
    decimation_factor = original_fs / target_fs
    if decimation_factor != int(decimation_factor):
        # Non-integer factor: resample using polyphase filtering
        gcd = np.gcd(int(original_fs), int(target_fs))
        up = int(target_fs // gcd)
        down = int(original_fs // gcd)
        resampled = signal.resample_poly(sig, up, down)
    else:
        # Integer factor: use scipy's decimate, which includes
        # an anti-aliasing filter by default
        resampled = signal.decimate(sig, int(decimation_factor), ftype='fir')
    return resampled


def irregular_to_uniform_grid(timestamps, values, target_fs, method='cubic'):
    """
    Resample an irregularly-timestamped signal onto a uniform
    time grid at the specified target sampling rate.
    """
    uniform_times = np.arange(timestamps[0], timestamps[-1], 1 / target_fs)

    if method == 'linear':
        interpolator = interp1d(timestamps, values, kind='linear')
    elif method == 'cubic':
        interpolator = CubicSpline(timestamps, values)
    else:
        raise ValueError(f"Unsupported method: {method}")

    uniform_values = interpolator(uniform_times)
    return uniform_times, uniform_values


def upsample_signal(sig, original_fs, target_fs):
    """
    Upsample a signal using polyphase resampling, which combines
    zero-insertion and low-pass filtering appropriately.
    """
    gcd = np.gcd(int(original_fs), int(target_fs))
    up = int(target_fs // gcd)
    down = int(original_fs // gcd)
    upsampled = signal.resample_poly(sig, up, down)
    return upsampled

# Example usage
# downsampled = downsample_with_antialiasing(raw_vibration, original_fs=51200, target_fs=25600)
# uniform_t, uniform_v = irregular_to_uniform_grid(irregular_ts, irregular_vals, target_fs=1000)
```

[Unverified] `scipy.signal.resample_poly` and `scipy.signal.decimate` are standard, well-documented library functions for polyphase resampling and decimation respectively; their default filter design parameters are generally reasonable starting points, but for diagnostically sensitive applications (e.g., preserving specific bearing fault frequencies through a downsampling step), the resulting anti-aliasing filter's cutoff and roll-off characteristics should be explicitly verified against the frequencies of interest rather than assumed adequate by default.

### Resampling for Specific PdM Applications

**Key Points**

- **Order tracking's angle-domain resampling**: A specialized application interpolating a time-domain vibration signal onto a constant-angular-increment grid, using the instantaneous shaft phase derived from a tachometer signal, as detailed under order tracking for variable-speed machinery.
- **Multi-sensor common-timebase alignment**: Resampling multiple sensors (potentially with different native rates and irregular timestamps) onto a shared uniform time grid, a prerequisite step for synchronized cross-sensor analyses as detailed under data synchronization across multiple sensors.
- **Short-gap interpolation for missing data**: Applying interpolation (typically linear or cubic spline) specifically to bridge short gaps in an otherwise regularly sampled signal, as detailed under missing data imputation techniques.
- **Long-term storage downsampling**: Systematically reducing raw waveform sampling rate for extended historical retention while preserving diagnostically relevant lower-frequency content, as discussed under scalable storage strategies for high-frequency sensor data.

### Limitations and Practical Considerations

- Downsampling without adequate anti-aliasing filtering is a subtle but serious error: the resulting corrupted spectrum can appear plausible at first glance while actually containing frequency-folded artifacts that could be mistaken for genuine low-frequency signal content, including potentially spurious apparent fault frequencies.
- Interpolation across gaps or onto a different grid can never recover genuine high-frequency information that was not actually captured in the original sampling; interpolation estimates a plausible continuous signal consistent with the available samples but does not create new information.
- Higher-order polynomial interpolation methods, if naively applied across many points rather than in a constrained piecewise (spline) manner, can introduce significant oscillatory overshoot artifacts, particularly problematic near the edges of the interpolation range.
- [Inference] The appropriate interpolation method and its associated computational cost should generally be chosen based on the specific downstream analysis's sensitivity to interpolation artifacts — a coarse dashboard trend visualization may tolerate simple linear interpolation, while an FFT-based fault-frequency analysis feeding an automated alarm threshold likely warrants more careful spline- or sinc-based interpolation and explicit validation against known reference signals where feasible.

### Next Steps

- Order Tracking for Variable Speed Machinery — Angle-Domain Resampling in Detail
- Data Synchronization Across Multiple Sensors — Common-Timebase Alignment
- Missing Data Imputation Techniques — Gap-Filling Interpolation Strategies
- Digital Filter Design for Anti-Aliasing and Band-Limiting Applications
- Scalable Storage for High-Frequency Sensor Data — Downsampling for Long-Term Retention