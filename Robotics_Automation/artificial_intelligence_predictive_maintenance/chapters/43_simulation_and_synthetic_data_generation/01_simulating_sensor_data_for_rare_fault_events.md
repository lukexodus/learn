## Simulating Sensor Data for Rare Fault Events


### Overview

Simulating sensor data for rare fault events addresses one of the most persistent challenges in predictive maintenance: real-world failure events are, by definition, rare, leaving most datasets severely imbalanced between abundant "healthy" operating data and scarce labeled failure examples. Simulation techniques generate synthetic sensor signals that represent plausible fault signatures, enabling model training, testing, and validation in scenarios where waiting for enough naturally occurring failures would be impractical, costly, or unsafe.

### Why Rare Fault Simulation Matters

**Key Points**

- Real failure events in industrial settings are inherently rare relative to normal operation, often representing well under 1% of collected sensor data, which severely limits the labeled examples available for supervised model training
- Waiting for naturally occurring failures to accumulate a statistically sufficient training set can take years and risks unplanned downtime, safety incidents, and equipment damage in the interim
- Simulation enables controlled generation of specific, targeted fault types (bearing spall, gear tooth crack, imbalance, misalignment) with known ground-truth severity and onset timing, which is rarely available with the same precision in field data
- Synthetic data supports testing model robustness across a wider range of fault severities and combinations than may have yet been observed in production

### Simulation Approaches Overview

```mermaid
flowchart TD
    A[Rare Fault Simulation Approaches] --> B[Physics-Based Modeling]
    A --> C[Signal Injection and Modification]
    A --> D[Generative Machine Learning]
    A --> E[Physical Test Rigs and Seeded Faults]
    B --> B1[Analytical Fault Frequency Models]
    B --> B2[Multi-Body Dynamics Simulation]
    C --> C1[Impulse/Transient Injection]
    C --> C2[Amplitude/Frequency Modulation]
    D --> D1[GANs for Time Series]
    D --> D2[Variational Autoencoders]
    D --> D3[Diffusion Models]
    E --> E1[Accelerated Life Testing]
    E --> E2[Seeded Fault Test Benches]
```

### Physics-Based Fault Simulation

Physics-based approaches generate synthetic vibration signals by modeling the known mechanical mechanisms that produce specific fault signatures, most commonly for bearing and gear faults where the underlying physics is well characterized.

**Bearing fault signal model:** a localized bearing defect produces a series of impulses at the characteristic defect frequency, modulated by resonance and shaft rotation effects:

```python
import numpy as np

def simulate_bearing_fault(duration, fs, defect_freq, resonance_freq, 
                             impulse_decay=0.02, noise_level=0.05):
    t = np.arange(0, duration, 1/fs)
    signal = np.zeros_like(t)

    impulse_period = 1 / defect_freq
    impulse_times = np.arange(0, duration, impulse_period)

    for impulse_time in impulse_times:
        idx = int(impulse_time * fs)
        decay_samples = int(impulse_decay * fs)
        if idx + decay_samples < len(signal):
            decay_envelope = np.exp(-np.arange(decay_samples) / (impulse_decay * fs / 5))
            resonance = np.sin(2 * np.pi * resonance_freq * np.arange(decay_samples) / fs)
            signal[idx:idx + decay_samples] += decay_envelope * resonance

    noise = np.random.normal(0, noise_level, len(signal))
    return t, signal + noise

t, bearing_fault_signal = simulate_bearing_fault(
    duration=2.0, fs=10000, defect_freq=87.3, resonance_freq=3000
)
```

This approach directly encodes the physical relationship between bearing geometry-derived fault frequencies (BPFO, BPFI, BSF, FTF) and the resulting impulsive, resonance-modulated signal, allowing generation of labeled training examples across a controlled range of defect severities and shaft speeds.

$$f_{BPFO} = \frac{N}{2} f_r \left(1 - \frac{d}{D}\cos\phi\right)$$

Where $N$ is the number of rolling elements, $f_r$ is shaft rotational frequency, $d$ is roller diameter, $D$ is pitch diameter, and $\phi$ is the contact angle — standard bearing geometry parameters used to compute the ball pass frequency outer race.

### Signal Injection Techniques

Rather than fully synthesizing a signal from physics, signal injection modifies existing healthy sensor recordings by superimposing fault-characteristic patterns, preserving the real background noise and operating conditions of the original data.

```python
def inject_impulsive_fault(healthy_signal, fs, fault_freq, severity=0.3, onset_time=None):
    t = np.arange(len(healthy_signal)) / fs
    fault_component = np.zeros_like(healthy_signal)

    impulse_period = 1 / fault_freq
    onset_idx = int(onset_time * fs) if onset_time else 0

    for impulse_time in np.arange(onset_time or 0, t[-1], impulse_period):
        idx = int(impulse_time * fs)
        if idx < len(fault_component):
            width = int(0.001 * fs)
            fault_component[idx:idx+width] += severity * np.hanning(width)

    return healthy_signal + fault_component

synthetic_faulty = inject_impulsive_fault(
    healthy_vibration_signal, fs=10000, fault_freq=132.7, 
    severity=0.4, onset_time=5.0
)
```

Progressive severity injection (gradually increasing the `severity` parameter over simulated time) can additionally generate synthetic degradation trajectories useful for training and validating Remaining Useful Life (RUL) regression models, which require examples spanning the full progression from incipient to advanced fault states.

### Generative Machine Learning Approaches

**Generative Adversarial Networks (GANs) for time series:** a generator network learns to produce synthetic fault signals that a discriminator network cannot distinguish from real (limited) fault examples, progressively improving synthetic signal realism.

```python
import torch
import torch.nn as nn

class TimeSeriesGenerator(nn.Module):
    def __init__(self, latent_dim, seq_len, num_features):
        super().__init__()
        self.seq_len = seq_len
        self.num_features = num_features
        self.lstm = nn.LSTM(latent_dim, 64, batch_first=True)
        self.fc = nn.Linear(64, num_features)

    def forward(self, z):
        # z shape: (batch, seq_len, latent_dim)
        lstm_out, _ = self.lstm(z)
        return self.fc(lstm_out)

class TimeSeriesDiscriminator(nn.Module):
    def __init__(self, num_features):
        super().__init__()
        self.lstm = nn.LSTM(num_features, 64, batch_first=True)
        self.fc = nn.Linear(64, 1)
        self.sigmoid = nn.Sigmoid()

    def forward(self, x):
        lstm_out, _ = self.lstm(x)
        return self.sigmoid(self.fc(lstm_out[:, -1, :]))
```

[Inference] GAN-based synthetic fault generation can be effective for augmenting limited fault datasets, but training stability and mode collapse are known practical challenges with adversarial training approaches; careful validation that generated signals preserve physically plausible spectral characteristics (rather than merely fooling the discriminator) is generally necessary before using GAN-generated data for downstream model training.

**Variational Autoencoders (VAEs)** offer an alternative generative approach with generally more stable training than GANs, learning a compressed latent representation of fault signal characteristics that can be sampled to generate new, varied examples:

```python
class FaultVAE(nn.Module):
    def __init__(self, input_dim, latent_dim):
        super().__init__()
        self.encoder_fc1 = nn.Linear(input_dim, 128)
        self.mu = nn.Linear(128, latent_dim)
        self.logvar = nn.Linear(128, latent_dim)
        self.decoder_fc1 = nn.Linear(latent_dim, 128)
        self.decoder_fc2 = nn.Linear(128, input_dim)

    def encode(self, x):
        h = torch.relu(self.encoder_fc1(x))
        return self.mu(h), self.logvar(h)

    def reparameterize(self, mu, logvar):
        std = torch.exp(0.5 * logvar)
        eps = torch.randn_like(std)
        return mu + eps * std

    def decode(self, z):
        h = torch.relu(self.decoder_fc1(z))
        return self.decoder_fc2(h)

    def forward(self, x):
        mu, logvar = self.encode(x)
        z = self.reparameterize(mu, logvar)
        return self.decode(z), mu, logvar
```

### Physical Test Rigs and Seeded Fault Data

Where feasible, physically seeding faults on a test rig (e.g., a bearing test bench with an intentionally introduced defect) produces the most realistic ground-truth data, since it captures real mechanical dynamics and sensor response characteristics that purely synthetic approaches may not fully replicate. Accelerated life testing runs equipment under elevated stress conditions (higher load, speed, or temperature) to induce failures more quickly than would occur under normal operating conditions, generating compressed-timeline degradation data.

**Key Points**

- Well-known public bearing/gear fault benchmark datasets (e.g., from university test rigs) are widely used in research literature and can supplement in-house simulation efforts, though their applicability to a specific organization's actual equipment and operating conditions should be validated rather than assumed
- Physical seeded-fault testing carries real costs (equipment, instrumentation, time) but provides a validation anchor against which purely synthetic or injected fault signals can be compared for physical plausibility

### Validating Synthetic Fault Data

**Key Points**

- **Spectral plausibility check** — verify that synthetic fault signals produce energy concentrations at the expected physically-derived fault frequencies (via FFT or envelope spectrum analysis) rather than arbitrary spectral content
- **Statistical distribution comparison** — compare time-domain statistical features (kurtosis, RMS, crest factor) of synthetic fault signals against any available real fault examples to confirm consistency of general statistical character
- **Downstream model validation** — the most rigorous test is whether a model trained partly or fully on synthetic data generalizes to real (even if limited) held-out fault examples; strong performance purely on synthetic-vs-synthetic validation splits does not guarantee real-world generalization
- **Domain expert review** — subject matter experts familiar with the specific failure mechanisms should review generated signals for physical plausibility, since purely statistical validation may miss domain-specific inconsistencies

### Combining Simulation with Real Data: Augmentation Strategy

```mermaid
flowchart LR
    A[Limited Real Fault Examples] --> B[Simulation/Augmentation Layer]
    C[Physics-Based Model] --> B
    D[Signal Injection] --> B
    E[Generative Model - GAN/VAE] --> B
    B --> F[Augmented Training Dataset]
    A --> F
    F --> G[Model Training]
    G --> H[Validation Against Held-Out Real Faults Only]
```

A common and generally recommended practice is to reserve any available real fault examples exclusively for validation and testing, using synthetic/simulated data only for training augmentation, so that model evaluation reflects genuine real-world generalization rather than performance on synthetic data the model may have implicitly learned to recognize.

### Common Pitfalls

- **Overfitting to synthetic signal artifacts**: models can learn to recognize idiosyncrasies of the specific simulation method (e.g., a particular noise distribution or impulse shape) rather than the genuine underlying fault physics, producing poor generalization to real sensor data
- **Neglecting operating condition variability**: synthetic fault signals generated at a single fixed speed/load condition may not generalize to the varying operating conditions encountered in real deployments; simulating faults across a representative range of operating conditions is generally necessary
- **Insufficient noise and confounding factor realism**: real industrial sensor data contains complex noise sources (electrical interference, other co-located machinery, sensor mounting variation) that oversimplified synthetic signals may fail to capture, leading to inflated validation performance that does not hold in production
- **Validating only against other synthetic data**: as noted above, reserving real fault examples exclusively for validation avoids the risk of a model appearing to perform well simply because it was evaluated on the same distribution it was trained to reproduce
- **Assuming physics-based models generalize across equipment variants**: fault frequency formulas and signal characteristics derived for one bearing/gear geometry do not automatically transfer to different equipment without recalculating the relevant physical parameters

### Example: End-to-End Rare Fault Simulation Pipeline

```python
import numpy as np

def generate_labeled_fault_dataset(num_healthy, num_faulty, fs, duration):
    dataset = []

    # Healthy signals: baseline noise only
    for _ in range(num_healthy):
        t = np.arange(0, duration, 1/fs)
        signal = np.random.normal(0, 0.05, len(t))
        dataset.append({"signal": signal, "label": 0, "fault_type": "healthy"})

    # Simulated bearing outer race fault signals at varying severity
    for i in range(num_faulty):
        severity = np.random.uniform(0.1, 0.6)
        _, signal = simulate_bearing_fault(
            duration=duration, fs=fs, defect_freq=87.3, 
            resonance_freq=3000, noise_level=0.05
        )
        signal = signal * severity
        dataset.append({"signal": signal, "label": 1, "fault_type": "bearing_outer_race"})

    return dataset

synthetic_dataset = generate_labeled_fault_dataset(
    num_healthy=200, num_faulty=200, fs=10000, duration=1.0
)
```

**Related Topics**

- Digital twin architectures for full-system predictive maintenance simulation
- Data augmentation techniques for imbalanced time-series classification
- Physics-informed machine learning combining first-principles models with data-driven approaches
- Transfer learning across equipment variants using synthetic pretraining data
- Accelerated life testing methodology and reliability engineering statistics
- Anomaly detection approaches that reduce reliance on labeled fault examples
- Signal processing libraries and toolkits used for fault frequency computation