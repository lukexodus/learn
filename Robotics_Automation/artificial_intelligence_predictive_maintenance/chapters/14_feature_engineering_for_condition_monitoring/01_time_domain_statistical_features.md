## Time Domain Statistical Features


### Overview

Time domain statistical features are scalar descriptors computed directly from a raw vibration (or other sensor) waveform without transforming it into the frequency or time-frequency domain. These features summarize the amplitude distribution, shape, and impulsiveness of a signal within a given analysis window, and remain among the most widely used, computationally inexpensive, and interpretable condition indicators in predictive maintenance (PdM). Despite the availability of more sophisticated frequency-domain and time-frequency techniques, time domain statistical features are frequently the first line of defense in condition monitoring systems, since they require no assumptions about resonance bands, kinematic fault frequencies, or shaft speed, and can be computed in real time with minimal computational overhead.

### Motivation: The Value of Simple, Interpretable Features

Time domain statistical features serve a distinct and complementary role relative to the frequency-domain and time-frequency techniques already established:

- **Computational simplicity**: Unlike envelope analysis, cepstrum analysis, or wavelet-based methods, time domain statistics require no FFT, filtering, or transform computation, making them well-suited to low-power edge processing or very high-throughput streaming pipelines.
- **No prior kinematic knowledge required**: Extracting bearing fault characteristic frequencies requires knowing bearing geometry and shaft speed; time domain statistics require none of this, making them a useful general-purpose "first alert" indicator even when detailed asset information is unavailable.
- **Sensitivity to overall signal impulsiveness and energy**: Certain time domain features (particularly kurtosis and crest factor) are specifically sensitive to the impulsive, transient character of early-stage bearing faults, providing diagnostic value despite their simplicity.
- **Industry-standard baseline indicators**: Many established vibration severity standards and long-standing condition monitoring practices are built around simple time domain metrics such as RMS, providing a well-understood, widely comparable baseline against more specialized techniques.

### Core Time Domain Statistical Features

For a signal $x[n]$ with $N$ samples within an analysis window:

#### Mean

$$\bar{x} = \frac{1}{N}\sum_{n=1}^{N} x[n]$$

Typically near zero for AC-coupled vibration signals; a nonzero mean can indicate a DC offset, sensor calibration issue, or a genuine constant load/orientation effect depending on sensor type.

#### Root Mean Square (RMS)

$$x_{RMS} = \sqrt{\frac{1}{N}\sum_{n=1}^{N} x[n]^2}$$

RMS represents the overall energy content of the signal and is one of the most widely used and standardized vibration severity indicators, forming the basis of several established vibration severity classification standards for various machine types and mounting conditions.

#### Peak Amplitude

$$x_{peak} = \max_{n} |x[n]|$$

The single largest absolute amplitude value within the window; sensitive to isolated extreme events but, used alone, provides no information about how frequently such events occur.

#### Peak-to-Peak Amplitude

$$x_{p-p} = \max_{n} x[n] - \min_{n} x[n]$$

The full amplitude range spanned by the signal; commonly used in displacement-based vibration measurements (as opposed to acceleration-based measurements, where RMS or peak is more common).

#### Standard Deviation and Variance

$$\sigma = \sqrt{\frac{1}{N}\sum_{n=1}^{N} (x[n] - \bar{x})^2}$$

For a zero-mean signal, standard deviation is numerically equivalent to RMS; variance ($\sigma^2$) is the squared form, sometimes used directly as a feature or in downstream statistical calculations.

### Shape and Impulsiveness Features

**Key Points**

#### Kurtosis

$$Kurtosis = \frac{\frac{1}{N}\sum_{n=1}^{N}(x[n] - \bar{x})^4}{\sigma^4}$$

Measures the "peakedness" or impulsiveness of the amplitude distribution. A Gaussian (normally distributed) signal has a kurtosis of 3 (or 0 for "excess kurtosis," the kurtosis value minus 3, a convention used by some software libraries). Elevated kurtosis indicates a distribution with heavier tails and a more peaked center than Gaussian, characteristic of a signal containing occasional large-amplitude impulsive events — such as those produced by early-stage bearing fault impacts — against an otherwise moderate background level. [Inference] Kurtosis is widely regarded as one of the more sensitive time domain indicators for early-stage bearing fault detection specifically because a developing localized defect produces impulsive events that are rare enough to elevate kurtosis substantially even while overall RMS energy remains only modestly elevated, though kurtosis does tend to decrease again as a fault becomes severe and generates near-continuous rather than isolated impacting.

#### Skewness

$$Skewness = \frac{\frac{1}{N}\sum_{n=1}^{N}(x[n] - \bar{x})^3}{\sigma^3}$$

Measures the asymmetry of the amplitude distribution. A symmetric distribution (as typically expected for healthy vibration) has skewness near zero; nonzero skewness can indicate an asymmetric fault mechanism, such as certain types of directional looseness or specific impact-generating fault geometries, though it is generally considered a less commonly relied-upon indicator than kurtosis.

#### Crest Factor

$$Crest\ Factor = \frac{x_{peak}}{x_{RMS}}$$

The ratio of peak amplitude to RMS, quantifying how much the signal's peak value stands out relative to its overall energy level. A healthy, relatively smooth vibration signal has a comparatively low, stable crest factor; a signal containing sharp, isolated impacts (as in an early-stage bearing fault) exhibits an elevated crest factor, since the peak amplitude grows disproportionately relative to the overall RMS energy.

#### Shape Factor

$$Shape\ Factor = \frac{x_{RMS}}{\frac{1}{N}\sum_{n=1}^{N}|x[n]|}$$

The ratio of RMS to the mean absolute value; relatively insensitive to overall signal amplitude and instead reflects the general waveform shape.

#### Impulse Factor

$$Impulse\ Factor = \frac{x_{peak}}{\frac{1}{N}\sum_{n=1}^{N}|x[n]|}$$

The ratio of peak amplitude to mean absolute value, another impulsiveness-sensitive metric conceptually related to crest factor.

#### Clearance Factor (Margin Factor)

$$Clearance\ Factor = \frac{x_{peak}}{\left(\frac{1}{N}\sum_{n=1}^{N}\sqrt{|x[n]|}\right)^2}$$

Uses the square root of the absolute value in its denominator rather than the absolute value directly, making it particularly sensitive to a small number of very large peak values, and consequently often cited as one of the more sensitive indicators for early-stage, low-duty-cycle impulsive faults.

### Feature Sensitivity Across Fault Progression Stages

| Feature | Sensitivity to Early-Stage (Incipient) Fault | Sensitivity to Advanced/Severe Fault | Notes |
| --- | --- | --- | --- |
| RMS | Low | High | Reflects overall energy; often lags behind impulsiveness-based indicators in early stages |
| Kurtosis | High | Decreasing (returns toward baseline) | Rises early due to rare impacts, then falls as impacting becomes near-continuous and less statistically distinct |
| Crest Factor | High | Decreasing (similar pattern to kurtosis) | Sensitive to isolated peaks; diminishes as the signal becomes more uniformly energetic |
| Peak Amplitude | Moderate | High | Grows with fault severity but can be noisy/erratic at the individual-window level |
| Clearance Factor | High | Variable | Highly sensitive to a small number of large peaks; can be noisy in practice |

[Inference] This general pattern — impulsiveness-sensitive features (kurtosis, crest factor, clearance factor) rising early and then declining as a fault becomes severe and the signal transitions from occasional impacts to near-continuous high-amplitude vibration — is a widely cited characteristic in the vibration analysis literature, though the exact progression and crossover points can vary meaningfully depending on the specific fault mechanism, machine type, and operating conditions, making it advisable to trend multiple complementary features together rather than relying on any single time domain statistic alone.

### Practical Implementation (Python)

```python
import numpy as np
from scipy.stats import kurtosis, skew

def extract_time_domain_features(signal):
    """
    Compute a standard set of time domain statistical features
    from a vibration signal window.
    """
    n = len(signal)
    mean_val = np.mean(signal)
    rms = np.sqrt(np.mean(signal ** 2))
    peak = np.max(np.abs(signal))
    peak_to_peak = np.max(signal) - np.min(signal)
    std_val = np.std(signal)

    mean_abs = np.mean(np.abs(signal))
    sqrt_abs_mean = np.mean(np.sqrt(np.abs(signal))) ** 2

    features = {
        'mean': mean_val,
        'rms': rms,
        'peak': peak,
        'peak_to_peak': peak_to_peak,
        'std': std_val,
        'kurtosis': kurtosis(signal, fisher=False),  # fisher=False gives standard (non-excess) kurtosis
        'skewness': skew(signal),
        'crest_factor': peak / (rms + 1e-12),
        'shape_factor': rms / (mean_abs + 1e-12),
        'impulse_factor': peak / (mean_abs + 1e-12),
        'clearance_factor': peak / (sqrt_abs_mean + 1e-12)
    }
    return features

# Example usage
# features = extract_time_domain_features(vib_signal_window)
```

[Unverified] The `fisher=False` argument shown above returns standard kurtosis (Gaussian baseline of 3) rather than excess kurtosis (Gaussian baseline of 0); different software libraries and vibration analysis conventions vary in which form they report by default, so care should be taken to confirm which convention is in use when comparing kurtosis values across different tools or published thresholds.

### Trending and Threshold-Based Alarming

Time domain statistical features are commonly used not as single-window snapshots but as **trended condition indicators**, tracked over the operational life of a component:

- **Baseline establishment**: Recording feature values during a known-healthy operating period to establish a reference baseline against which future deviations are compared.
- **Fixed absolute thresholds**: Comparing trended features against established industry vibration severity standards or manufacturer-specified limits, where available.
- **Statistical/relative thresholds**: Setting alarm thresholds based on the asset's own historical baseline variability (e.g., a chosen number of standard deviations above the established healthy baseline), useful when standardized absolute thresholds are unavailable or not well suited to a specific machine's characteristics.
- **Multi-feature trend correlation**: Since different features (RMS, kurtosis, crest factor) exhibit different sensitivity patterns across fault progression stages, trending several complementary features together generally provides a more complete and robust picture of fault development than relying on any single indicator.

### Applications in Predictive Maintenance

- **First-line, low-overhead condition monitoring**: Providing a computationally cheap, always-on baseline layer of fault detection, well-suited to edge deployment or continuous streaming pipelines as discussed under stream processing architectures.
- **Complementing frequency-domain diagnostics**: Serving as trigger indicators that prompt more detailed frequency-domain analysis (envelope analysis, cepstrum analysis) when a threshold is crossed, rather than running computationally heavier techniques continuously on every signal.
- **Feature inputs to machine learning models**: Time domain statistics are commonly included alongside frequency-domain and time-frequency features in the broader feature vectors used for fault classification and RUL estimation models.
- **Standardized reporting and dashboarding**: RMS and peak-based metrics in particular are widely used in industry-standard vibration severity reporting, providing continuity with long-established condition monitoring practices and regulatory or contractual vibration limits.

### Limitations

- Time domain statistical features generally provide no information about *which* specific fault mechanism (bearing, gear, imbalance) is responsible for an observed deviation, unlike frequency-domain techniques that can localize energy to specific kinematic fault frequencies.
- Impulsiveness-sensitive features (kurtosis, crest factor, clearance factor) can be sensitive to unrelated impulsive noise sources (e.g., electrical interference, external mechanical impacts) as discussed under general outlier detection and noise filtering, potentially producing false alarms if not corroborated with frequency-domain analysis.
- The characteristic rise-then-fall pattern of impulsiveness-sensitive features across fault progression means a feature that appears to be trending back toward "normal" could, in some cases, actually reflect a fault that has progressed to a severe stage rather than genuine improvement, making naive single-point threshold interpretation potentially misleading without considering the broader trend history.
- [Inference] Because no single time domain statistic reliably indicates fault severity across the entire progression from incipient to severe, relying on time domain features in isolation—without complementary frequency-domain confirmation or multi-feature trend analysis—risks both missed early detections and misinterpreted severity assessments.

### Next Steps

- Frequency Domain Feature Extraction — Complementing Time Domain Indicators
- Envelope Analysis for Bearing Faults — Confirming Kurtosis-Flagged Anomalies
- Condition Indicator Trending and Threshold-Based Alarm Design
- Time-Frequency Feature Extraction — Combining Time and Frequency Domain Insights
- Remaining Useful Life (RUL) Estimation Using Trended Condition Indicators