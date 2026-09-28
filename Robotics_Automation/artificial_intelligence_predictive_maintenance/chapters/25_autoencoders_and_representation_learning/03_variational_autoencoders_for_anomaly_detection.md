## Variational Autoencoders for Anomaly Detection

### Overview

A variational autoencoder (VAE) reformulates the autoencoder as a probabilistic generative model: rather than mapping an input deterministically to a single latent point, the encoder produces the parameters of a probability distribution over latent codes, and the decoder reconstructs from samples drawn from that distribution. This probabilistic structure, combined with a regularization term that pulls the learned latent distribution toward a known prior, produces a smooth, continuous latent space with well-defined density estimates — properties a vanilla autoencoder does not guarantee. For anomaly detection in predictive maintenance, this enables anomaly scoring based not only on reconstruction error but also on the probabilistic likelihood of an observation under the learned healthy-state model, and supports generative sampling of synthetic degradation-adjacent data for augmentation.

### Key Points

- **Probabilistic encoder**: Rather than outputting a point $z = f_\theta(x)$, the encoder outputs the parameters of a distribution $q_\phi(z|x)$, typically a diagonal Gaussian $\mathcal{N}(\mu_\phi(x), \sigma_\phi^2(x))$.
- **Reparameterization trick**: Sampling $z \sim q_\phi(z|x)$ is made differentiable by expressing the sample as a deterministic function of $\mu_\phi(x)$, $\sigma_\phi(x)$, and independent noise $\epsilon \sim \mathcal{N}(0, I)$: $z = \mu_\phi(x) + \sigma_\phi(x) \odot \epsilon$.
- **ELBO objective**: Training maximizes the evidence lower bound (ELBO), which combines a reconstruction term with a KL-divergence regularization term pulling $q_\phi(z|x)$ toward a prior $p(z)$, typically $\mathcal{N}(0, I)$.
- **Regularized, smooth latent space**: The KL term prevents the encoder from mapping each input to an arbitrarily separated point, encouraging a continuous latent manifold where nearby points decode to similar outputs — this smoothness is what enables meaningful generative sampling and density-based anomaly scoring.
- **Anomaly scoring options**: A VAE trained on healthy-state data supports multiple complementary anomaly scores — reconstruction probability (not just error), KL divergence of a new input's posterior from the prior, and direct evaluation of approximate marginal likelihood.
- **Generative capability**: Because the latent prior is known and the latent space is regularized to be continuous, sampling $z \sim p(z)$ and decoding produces plausible synthetic data resembling the training distribution — a capability vanilla autoencoders lack by default.

### The ELBO Objective

VAEs are trained by maximizing a lower bound on the log-likelihood of the data, since the true marginal likelihood $p(x) = \int p(x|z)p(z)\,dz$ is intractable to compute directly:

$$\log p(x) \geq \text{ELBO} = \mathbb{E}_{q_\phi(z|x)}\left[\log p_\theta(x|z)\right] - D_{KL}\big(q_\phi(z|x) \, \| \, p(z)\big)$$

The first term is a reconstruction likelihood (analogous to the reconstruction loss in a standard autoencoder); the second term penalizes divergence between the approximate posterior $q_\phi(z|x)$ and the prior $p(z)$. Training minimizes the negative ELBO:

$$\mathcal{L}(\theta,\phi) = -\mathbb{E}_{q_\phi(z|x)}\left[\log p_\theta(x|z)\right] + D_{KL}\big(q_\phi(z|x) \, \| \, p(z)\big)$$

For a Gaussian posterior $q_\phi(z|x) = \mathcal{N}(\mu, \sigma^2 I)$ and standard normal prior $p(z) = \mathcal{N}(0, I)$, the KL term has a closed form:

$$D_{KL}\big(q_\phi(z|x) \, \| \, \mathcal{N}(0,I)\big) = \frac{1}{2}\sum_{j=1}^{k} \left(\mu_j^2 + \sigma_j^2 - \log \sigma_j^2 - 1\right)$$

For continuous sensor data with a Gaussian decoder $p_\theta(x|z) = \mathcal{N}(\hat{x}, I)$ (fixed unit variance, a common simplification), the reconstruction term reduces to (up to a constant) the standard mean squared error:

$$-\mathbb{E}_{q_\phi(z|x)}\left[\log p_\theta(x|z)\right] \propto \lVert x - \hat{x} \rVert_2^2$$

### Reparameterization Trick

Directly sampling $z \sim q_\phi(z|x)$ inside the computational graph blocks gradient flow through the sampling operation. The reparameterization trick rewrites the sample as a deterministic, differentiable function of the distribution parameters and external noise:

$$z = \mu_\phi(x) + \sigma_\phi(x) \odot \epsilon, \qquad \epsilon \sim \mathcal{N}(0, I)$$

Because $\epsilon$ is sampled independently of the network parameters, gradients can flow through $\mu_\phi(x)$ and $\sigma_\phi(x)$ via standard backpropagation, while the stochasticity is isolated in $\epsilon$, which requires no gradient.

### Architecture Diagram

**VAE Architecture with Reparameterization (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400">
<rect x="0" y="0" width="900" height="400" fill="#ffffff" />
<text x="450" y="24" font-size="15" font-weight="bold" text-anchor="middle" font-family="sans-serif">Variational Autoencoder (svg_diagram)</text>
<rect x="40" y="180" width="120" height="45" fill="#dbeafe" stroke="#1e40af" />
<text x="100" y="207" font-family="sans-serif" font-size="12" text-anchor="middle">Input x</text>
<rect x="220" y="180" width="140" height="45" fill="#bfdbfe" stroke="#1e40af" />
<text x="290" y="207" font-family="sans-serif" font-size="12" text-anchor="middle">Encoder q_φ(z|x)</text>
<line x1="160" y1="202" x2="220" y2="202" stroke="#374151" stroke-width="1.5" marker-end="url(#v1)" />
<rect x="420" y="120" width="90" height="40" fill="#fde68a" stroke="#b45309" />
<text x="465" y="145" font-family="sans-serif" font-size="12" text-anchor="middle">μ(x)</text>
<rect x="420" y="230" width="90" height="40" fill="#fde68a" stroke="#b45309" />
<text x="465" y="255" font-family="sans-serif" font-size="12" text-anchor="middle">σ(x)</text>
<line x1="360" y1="195" x2="420" y2="145" stroke="#374151" stroke-width="1.5" marker-end="url(#v1)" />
<line x1="360" y1="210" x2="420" y2="250" stroke="#374151" stroke-width="1.5" marker-end="url(#v1)" />
<circle cx="590" cy="195" r="22" fill="#fecaca" stroke="#991b1b" stroke-width="1.5" />
<text x="590" y="192" font-family="sans-serif" font-size="10" text-anchor="middle">z = μ+σ⊙ε</text>
<text x="590" y="204" font-family="sans-serif" font-size="9" text-anchor="middle">ε~N(0,I)</text>
<line x1="510" y1="140" x2="573" y2="180" stroke="#374151" stroke-width="1.5" marker-end="url(#v1)" />
<line x1="510" y1="250" x2="573" y2="210" stroke="#374151" stroke-width="1.5" marker-end="url(#v1)" />
<rect x="660" y="175" width="130" height="45" fill="#bbf7d0" stroke="#065f46" />
<text x="725" y="202" font-family="sans-serif" font-size="12" text-anchor="middle">Decoder p_θ(x|z)</text>
<line x1="612" y1="195" x2="660" y2="197" stroke="#374151" stroke-width="1.5" marker-end="url(#v1)" />
<rect x="660" y="90" width="130" height="40" fill="#c7d2fe" stroke="#3730a3" />
<text x="725" y="115" font-family="sans-serif" font-size="12" text-anchor="middle">Reconstruction x̂</text>
<line x1="725" y1="175" x2="725" y2="130" stroke="#374151" stroke-width="1.5" marker-end="url(#v1)" />

<text x="465" y="320" font-family="sans-serif" font-size="12" fill="`#6b7280`" text-anchor="middle">Loss = Reconstruction term + KL( q_φ(z|x) ‖ N(0,I) )</text>

<text x="465" y="340" font-family="sans-serif" font-size="11" fill="`#6b7280`" text-anchor="middle">KL term pulls posterior toward the prior, regularizing latent space</text>

</svg>

### Anomaly Scoring with a VAE

A VAE trained exclusively on healthy-state data supports several anomaly scores beyond plain reconstruction error:

**1. Reconstruction error** (as in a vanilla or denoising autoencoder):

$$e(x) = \lVert x - \hat{x} \rVert_2^2, \qquad \hat{x} = \text{Decoder}(\mu_\phi(x))$$

**2. Reconstruction probability** (An & Cho's method): Rather than a single point reconstruction, multiple latent samples $z^{(1)}, \dots, z^{(L)} \sim q_\phi(z|x)$ are drawn, each decoded, and the average likelihood of $x$ under the resulting reconstruction distributions is computed:

$$\text{ReconProb}(x) = \frac{1}{L}\sum_{l=1}^{L} \log p_\theta\big(x \,|\, z^{(l)}\big)$$

Low reconstruction probability indicates the input is unlikely under the model's learned healthy-state generative process, and this stochastic averaging over multiple latent samples generally produces a more robust anomaly score than a single deterministic reconstruction, since it accounts for the full posterior uncertainty rather than only its mean.

**3. KL divergence of the posterior from the prior**: An input whose encoded posterior $q_\phi(z|x)$ diverges substantially from the prior $p(z) = \mathcal{N}(0,I)$ — despite the model having been regularized during training to keep healthy-state posteriors close to this prior — can itself signal an anomalous input, since anomalous inputs are out-of-distribution relative to what the encoder learned to map close to the prior.

**4. Combined ELBO-based score**: Using the negative ELBO itself (reconstruction term plus KL term) as a unified anomaly score, since it directly reflects how well the input is explained by the full generative model rather than either component in isolation.

### Example: VAE for Multivariate Sensor Data

```python
import torch
import torch.nn as nn
import torch.nn.functional as F

class VAE(nn.Module):
    def __init__(self, input_dim, latent_dim, hidden_dims=(64, 32)):
        super().__init__()
        # Encoder
        encoder_layers = []
        prev_dim = input_dim
        for h in hidden_dims:
            encoder_layers += [nn.Linear(prev_dim, h), nn.ReLU()]
            prev_dim = h
        self.encoder_body = nn.Sequential(*encoder_layers)
        self.fc_mu = nn.Linear(prev_dim, latent_dim)
        self.fc_logvar = nn.Linear(prev_dim, latent_dim)

        # Decoder
        decoder_layers = []
        prev_dim = latent_dim
        for h in reversed(hidden_dims):
            decoder_layers += [nn.Linear(prev_dim, h), nn.ReLU()]
            prev_dim = h
        decoder_layers.append(nn.Linear(prev_dim, input_dim))
        self.decoder = nn.Sequential(*decoder_layers)

    def encode(self, x):
        h = self.encoder_body(x)
        return self.fc_mu(h), self.fc_logvar(h)

    def reparameterize(self, mu, logvar):
        std = torch.exp(0.5 * logvar)
        eps = torch.randn_like(std)
        return mu + eps * std

    def forward(self, x):
        mu, logvar = self.encode(x)
        z = self.reparameterize(mu, logvar)
        x_hat = self.decoder(z)
        return x_hat, mu, logvar, z


def vae_loss(x, x_hat, mu, logvar):
    recon_loss = F.mse_loss(x_hat, x, reduction='sum') / x.size(0)
    kl_loss = -0.5 * torch.sum(1 + logvar - mu.pow(2) - logvar.exp()) / x.size(0)
    return recon_loss + kl_loss, recon_loss, kl_loss


@torch.no_grad()
def reconstruction_probability(model, x, num_samples=10):
    mu, logvar = model.encode(x)
    std = torch.exp(0.5 * logvar)
    log_probs = []
    for _ in range(num_samples):
        z = model.reparameterize(mu, logvar)
        x_hat = model.decoder(z)
        # assuming unit-variance Gaussian decoder likelihood
        log_p = -0.5 * torch.sum((x - x_hat) ** 2, dim=1)
        log_probs.append(log_p)
    return torch.stack(log_probs, dim=0).mean(dim=0)  # (batch,)
```

Training loop with beta-weighted KL term (beta-VAE, useful to tune reconstruction/regularization trade-off):

```python
model = VAE(input_dim=14, latent_dim=4, hidden_dims=(64, 32))
optimizer = torch.optim.Adam(model.parameters(), lr=1e-3)
beta = 1.0  # increase beta for stronger latent regularization / disentanglement

for x_batch in healthy_state_loader:
    optimizer.zero_grad()
    x_hat, mu, logvar, z = model(x_batch)
    recon_loss = F.mse_loss(x_hat, x_batch, reduction='sum') / x_batch.size(0)
    kl_loss = -0.5 * torch.sum(1 + logvar - mu.pow(2) - logvar.exp()) / x_batch.size(0)
    loss = recon_loss + beta * kl_loss
    loss.backward()
    optimizer.step()

# Inference-time anomaly scoring
anomaly_scores = -reconstruction_probability(model, test_batch, num_samples=20)
```

### Output

After training on healthy-state data, computing the reconstruction probability across a full run-to-failure test trajectory typically produces a score that stays high (low anomaly score) during healthy operation and drops sharply as degradation onset occurs — often with a cleaner, less noisy separation than plain reconstruction error alone, since the multi-sample averaging in reconstruction probability accounts for posterior uncertainty rather than relying on a single point estimate. Visualizing the 2D projection of the latent space (if `latent_dim=2`, or via a further dimensionality reduction of a higher-dimensional latent space) commonly shows healthy-state samples clustered near the prior's mode, with degraded samples drifting outward as the unit approaches failure.

### The Beta-VAE Trade-off

Introducing a weighting coefficient $\beta$ on the KL term:

$$\mathcal{L}_\beta = \text{ReconLoss} + \beta \cdot D_{KL}\big(q_\phi(z|x) \, \| \, p(z)\big)$$

allows explicit control over the reconstruction-regularization trade-off. Higher $\beta$ produces a more strongly regularized, smoother latent space (often more disentangled, with individual latent dimensions corresponding to more interpretable factors of variation) at the cost of reconstruction fidelity; lower $\beta$ approaches the behavior of a vanilla autoencoder with less latent-space structure. [Inference] For anomaly detection specifically, a moderate $\beta$ is often preferred over the extremes, since very low $\beta$ forfeits the density-based anomaly-scoring benefits of the VAE framework, while very high $\beta$ can degrade reconstruction fidelity enough to blur the distinction between healthy and mildly anomalous inputs — but the optimal value is dataset-dependent and should be tuned via validation rather than fixed a priori.

### Common Pitfalls

- Training the VAE on a mix of healthy and degraded/anomalous data, causing the learned generative model to assign reasonable likelihood to degraded patterns and substantially weakening its anomaly-detection utility.
- Using a fixed, small number of reconstruction-probability samples ($L$) for anomaly scoring, producing a noisy anomaly score estimate; increasing $L$ trades additional compute for a more stable score.
- Setting $\beta$ without validation, risking posterior collapse (where the KL term dominates and the model ignores the input entirely, mapping all inputs to the prior) at high $\beta$, or insufficient latent regularization at low $\beta$ that undermines the probabilistic anomaly-scoring benefits.
- Assuming the VAE's Gaussian decoder likelihood assumption (commonly used for simplicity) is an accurate model of the true sensor noise distribution; if sensor noise is heavy-tailed or non-Gaussian, the reconstruction-probability anomaly score's absolute values may be miscalibrated even if its relative ranking remains useful.
- Comparing anomaly scores across VAEs trained with different $\beta$ values or different decoder likelihood assumptions as though they were on the same scale; ELBO-based scores are only directly comparable within a fixed model configuration.

### Comparison: VAE vs. Vanilla/Denoising Autoencoder for Anomaly Detection

| Property | Vanilla AE | Denoising AE | VAE |
| --- | --- | --- | --- |
| Latent space structure | No guaranteed structure | No guaranteed structure | Regularized, continuous (via KL to prior) |
| Anomaly scoring options | Reconstruction error only | Reconstruction error only | Reconstruction error, reconstruction probability, KL divergence, ELBO |
| Robustness to input noise | Lower | Higher (by design) | Moderate (not explicitly denoising, but posterior sampling adds some robustness) |
| Generative sampling capability | No (in general) | No (in general) | Yes, via sampling the prior |
| Training complexity | Low | Low–moderate | Moderate (reparameterization, KL term, potential posterior collapse risk) |

**Related Topics**

- Beta-VAE and Disentangled Representation Learning
- Reconstruction Probability vs. Reconstruction Error Anomaly Scoring
- Posterior Collapse Diagnosis and Mitigation in Variational Autoencoders
- Sequence VAEs for Temporal Degradation Data
- Synthetic Data Generation via VAE Sampling for Small Run-to-Failure Datasets
- Density-Based vs. Reconstruction-Based Anomaly Detection Methods