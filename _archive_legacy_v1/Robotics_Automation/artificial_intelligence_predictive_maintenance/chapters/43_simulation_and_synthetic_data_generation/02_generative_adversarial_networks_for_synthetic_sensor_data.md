## Generative Adversarial Networks for Synthetic Sensor Data


### Overview

Generative Adversarial Networks (GANs) are a class of generative deep learning models consisting of two competing neural networks — a generator and a discriminator — trained simultaneously in an adversarial process. For predictive maintenance, GANs are used to synthesize realistic sensor time-series data, most commonly to augment scarce fault examples, balance heavily skewed healthy-versus-faulty datasets, and generate diverse degradation trajectories for training more robust downstream models.

### Core GAN Architecture and Training Dynamic

```mermaid
flowchart TD
    A[Random Noise Vector z] --> B[Generator Network]
    B --> C[Synthetic Sensor Signal]
    D[Real Sensor Signal] --> E{Discriminator Network}
    C --> E
    E --> F[Real or Fake Classification]
    F --> G[Discriminator Loss - Update Discriminator]
    F --> H[Generator Loss - Update Generator]
    G --> E
    H --> B
```

**Key Points**

- The **generator** learns to map random noise vectors into synthetic data samples that resemble the real data distribution
- The **discriminator** learns to distinguish real samples from synthetic ones produced by the generator
- Training proceeds as a minimax game: the generator tries to fool the discriminator, while the discriminator tries to correctly classify real versus fake, and both networks improve iteratively
- Convergence, ideally, results in a generator that produces samples indistinguishable from real data by the discriminator; in practice, achieving stable convergence is one of the most cited practical challenges with GAN training

$$\min_G \max_D \; \mathbb{E}_{x \sim p_{data}}[\log D(x)] + \mathbb{E}_{z \sim p_z}[\log(1 - D(G(z)))]$$

### GAN Architectures Suited to Time-Series Sensor Data

**Key Points**

- **RGAN / RCGAN (Recurrent GANs)** — use LSTM or GRU layers in both generator and discriminator to capture temporal dependencies inherent in sensor time series
- **TimeGAN** — explicitly combines adversarial training with supervised autoregressive loss and an embedding network, designed specifically to preserve temporal dynamics that standard GANs may fail to capture
- **Conditional GANs (cGAN)** — condition generation on auxiliary information (e.g., fault type, severity level, operating speed), enabling targeted generation of specific fault categories rather than an undifferentiated pool of synthetic signals
- **1D Convolutional GANs (DCGAN variants adapted to 1D)** — use 1D convolutional layers instead of fully connected or recurrent layers, often effective for capturing local waveform morphology such as impulsive bearing fault transients

### Implementation: LSTM-Based Conditional GAN for Fault Signal Generation

```python
import torch
import torch.nn as nn

class ConditionalGenerator(nn.Module):
    def __init__(self, latent_dim, condition_dim, seq_len, hidden_size=64):
        super().__init__()
        self.seq_len = seq_len
        self.lstm = nn.LSTM(latent_dim + condition_dim, hidden_size, 
                             num_layers=2, batch_first=True)
        self.fc = nn.Linear(hidden_size, 1)

    def forward(self, z, condition):
        # condition: e.g., one-hot fault type, repeated across sequence
        condition_expanded = condition.unsqueeze(1).repeat(1, self.seq_len, 1)
        combined_input = torch.cat([z, condition_expanded], dim=-1)
        lstm_out, _ = self.lstm(combined_input)
        return self.fc(lstm_out)

class ConditionalDiscriminator(nn.Module):
    def __init__(self, condition_dim, hidden_size=64):
        super().__init__()
        self.lstm = nn.LSTM(1 + condition_dim, hidden_size, batch_first=True)
        self.fc = nn.Linear(hidden_size, 1)

    def forward(self, x, condition):
        seq_len = x.size(1)
        condition_expanded = condition.unsqueeze(1).repeat(1, seq_len, 1)
        combined_input = torch.cat([x, condition_expanded], dim=-1)
        lstm_out, _ = self.lstm(combined_input)
        return torch.sigmoid(self.fc(lstm_out[:, -1, :]))
```

### Training Loop

```python
import torch.optim as optim

generator = ConditionalGenerator(latent_dim=10, condition_dim=4, seq_len=500)
discriminator = ConditionalDiscriminator(condition_dim=4)

g_optimizer = optim.Adam(generator.parameters(), lr=2e-4, betas=(0.5, 0.999))
d_optimizer = optim.Adam(discriminator.parameters(), lr=2e-4, betas=(0.5, 0.999))
criterion = nn.BCELoss()

def train_step(real_signals, conditions, batch_size, latent_dim, seq_len):
    real_labels = torch.ones(batch_size, 1)
    fake_labels = torch.zeros(batch_size, 1)

    # Train Discriminator
    d_optimizer.zero_grad()
    real_output = discriminator(real_signals, conditions)
    d_loss_real = criterion(real_output, real_labels)

    z = torch.randn(batch_size, seq_len, latent_dim)
    fake_signals = generator(z, conditions)
    fake_output = discriminator(fake_signals.detach(), conditions)
    d_loss_fake = criterion(fake_output, fake_labels)

    d_loss = d_loss_real + d_loss_fake
    d_loss.backward()
    d_optimizer.step()

    # Train Generator
    g_optimizer.zero_grad()
    fake_output_for_g = discriminator(fake_signals, conditions)
    g_loss = criterion(fake_output_for_g, real_labels)  # generator wants discriminator to say "real"
    g_loss.backward()
    g_optimizer.step()

    return d_loss.item(), g_loss.item()
```

Using `betas=(0.5, 0.999)` for the Adam optimizer is a commonly cited convention in GAN training literature, generally believed to improve training stability relative to Adam's default momentum settings, though optimal hyperparameters remain dataset- and architecture-dependent.

### Known Training Challenges

**Key Points**

- **Mode collapse** — the generator learns to produce a limited variety of outputs (or even a single output) that reliably fools the discriminator, rather than capturing the full diversity of the real data distribution; this is a well-documented failure mode in GAN training generally, not specific to sensor data applications
- **Training instability** — the adversarial minimax dynamic can oscillate rather than converge, particularly if the discriminator becomes too strong (providing no useful gradient signal to the generator) or too weak (providing no meaningful feedback)
- **Vanishing gradients** — if the discriminator perfectly distinguishes real from fake early in training, gradients passed back to the generator can vanish, stalling learning
- **Evaluation difficulty** — unlike supervised learning, there is no single universally accepted loss metric that directly indicates sample quality; qualitative inspection and downstream task performance are often necessary alongside any quantitative metrics

**Mitigation techniques commonly cited in the literature:**

- **Wasserstein GAN (WGAN)** — replaces the standard GAN loss with the Wasserstein distance, which [Inference] is generally reported to provide more stable training gradients and a more interpretable loss curve correlated with sample quality, though this depends on proper implementation of the gradient penalty or weight clipping constraint
- **Gradient penalty (WGAN-GP)** — enforces a Lipschitz constraint via a gradient penalty term rather than hard weight clipping, generally considered an improvement over the original WGAN weight-clipping approach
- **Spectral normalization** — normalizes discriminator weights to stabilize training dynamics
- **Feature matching loss** — trains the generator to match statistics of intermediate discriminator layer activations rather than solely trying to maximize the discriminator's classification error

### Evaluating Synthetic Sensor Data Quality

```python
import numpy as np
from scipy.stats import wasserstein_distance
from scipy import signal as sp_signal

def evaluate_synthetic_quality(real_signals, synthetic_signals, fs):
    metrics = {}

    # Distributional similarity (time-domain)
    real_rms = [np.sqrt(np.mean(s**2)) for s in real_signals]
    synth_rms = [np.sqrt(np.mean(s**2)) for s in synthetic_signals]
    metrics["rms_wasserstein_distance"] = wasserstein_distance(real_rms, synth_rms)

    # Spectral similarity
    real_psd_avg = np.mean([sp_signal.welch(s, fs=fs)[1] for s in real_signals], axis=0)
    synth_psd_avg = np.mean([sp_signal.welch(s, fs=fs)[1] for s in synthetic_signals], axis=0)
    metrics["psd_correlation"] = np.corrcoef(real_psd_avg, synth_psd_avg)[0, 1]

    return metrics
```

**Key Points**

- **Wasserstein distance** between real and synthetic feature distributions provides a quantitative measure of distributional similarity, with lower values indicating closer alignment
- **Power spectral density (PSD) correlation** checks whether synthetic signals preserve the frequency-domain characteristics of real fault signatures, an important check for signals meant to represent bearing/gear faults with known characteristic frequencies
- **Discriminative score** — train a separate classifier to distinguish real from synthetic data; a discriminative score close to random chance (50% accuracy) suggests the synthetic data is difficult to distinguish from real data
- **Predictive score (train-on-synthetic, test-on-real, or TSTR)** — train a downstream predictive model on synthetic data and evaluate its performance on real held-out data, which is generally considered the most rigorous and practically relevant validation approach for predictive maintenance applications

### Integration into the PdM Data Augmentation Pipeline

```mermaid
flowchart LR
    A[Limited Real Fault Examples] --> B[GAN Training]
    B --> C[Trained Generator]
    C --> D[Synthetic Fault Signal Pool]
    A --> E[Combined Training Dataset]
    D --> E
    E --> F[Downstream Classifier/RUL Model Training]
    F --> G[Validation on Held-Out Real Faults Only]
```

A consistent practice across generative augmentation approaches is reserving all available real fault examples exclusively for validation and testing, using GAN-generated data only to augment the training set, so that reported model performance reflects genuine generalization to real-world conditions rather than performance inflated by validating against the same distribution used to train the generator.

### Comparison: GANs vs. Other Generative Approaches for Sensor Data

| Approach | Strengths | Limitations |
| --- | --- | --- |
| GAN (RGAN, TimeGAN, cGAN) | Can produce sharp, realistic-looking synthetic signals; conditional variants enable targeted fault-type generation | Training instability, mode collapse risk, harder to evaluate objectively |
| Variational Autoencoder (VAE) | Generally more stable training, provides an interpretable latent space | Synthetic outputs can be blurrier/less sharp than GAN outputs, potentially underrepresenting fine transient detail |
| Diffusion models | [Inference] Increasingly reported in recent literature as producing high-fidelity synthetic time series with more stable training than GANs | Computationally more expensive to sample from; less mature tooling specifically for industrial sensor time series as of the current knowledge base |
| Physics-based simulation | Directly encodes known fault mechanics, fully interpretable | Limited to fault types with well-characterized physical models; less flexible for capturing unknown or complex fault interactions |

### Common Pitfalls

- **Accepting visually plausible synthetic signals without quantitative validation**: a signal that "looks reasonable" in a time-domain plot may still lack correct spectral characteristics at physically meaningful fault frequencies; PSD correlation and envelope spectrum checks should be part of routine validation
- **Ignoring mode collapse**: a GAN that appears to train successfully (low discriminator loss) may actually be producing a narrow range of near-identical synthetic samples; diversity metrics or manual inspection across many generated samples should be checked
- **Validating exclusively with train-on-synthetic, test-on-synthetic splits**: this measures how well the generator fits its own training distribution, not whether the synthetic data usefully improves real-world model performance; TSTR evaluation against real held-out data is the more meaningful test
- **Insufficient conditioning granularity**: an unconditional or coarsely-conditioned GAN may blend characteristics of different fault types or severities together, producing ambiguous synthetic examples that harm rather than help classifier training
- **Underestimating computational and tuning cost**: GAN training often requires substantially more hyperparameter tuning and experimentation than supervised model training to achieve stable, useful results, which should be factored into project timelines

### Related Topics

- Simulating sensor data for rare fault events using physics-based and injection methods
- Variational Autoencoders for unsupervised anomaly detection
- Diffusion models for time-series generation
- TimeGAN and other specialized time-series generative architectures
- Evaluation metrics for synthetic data quality (discriminative score, TSTR methodology)
- Class imbalance handling techniques for fault classification models
- Digital twin architectures as a complementary simulation approach