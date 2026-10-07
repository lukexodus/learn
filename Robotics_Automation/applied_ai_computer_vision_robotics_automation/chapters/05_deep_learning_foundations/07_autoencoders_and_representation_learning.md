## Autoencoders and Representation Learning


### Overview

Autoencoders are unsupervised neural architectures that learn compressed representations (encodings) of input data by reconstructing that input through a bottleneck. In robotics and computer vision, autoencoders serve as a foundation for dimensionality reduction, anomaly detection (e.g., visual defect inspection), pretraining visual backbones without labels, and learning compact latent state spaces for downstream control (world models, latent-space planning).

### Core Architecture

An autoencoder consists of two functions:

$$z = f_\theta(x) \quad \text{(encoder)}, \qquad \hat{x} = g_\phi(z) \quad \text{(decoder)}$$

trained to minimize reconstruction error, typically:

$$\mathcal{L}_{AE} = \|x - g_\phi(f_\theta(x))\|^2$$

The bottleneck dimensionality $\dim(z) \ll \dim(x)$ forces the encoder to discard redundant information and retain the input's principal factors of variation. **[Confirmed]** With a linear encoder/decoder and MSE loss, an autoencoder's optimal solution spans the same subspace as PCA's top principal components — this equivalence is a standard theoretical result and does not hold once nonlinear activations are introduced.

#### Diagram: Basic Autoencoder Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="24" font-size="16" text-anchor="middle" font-weight="bold">Autoencoder Architecture (svg_diagram)</text>
<rect x="20" y="80" width="60" height="100" fill="#4A90D9" opacity="0.8" />
<text x="50" y="200" font-size="12" text-anchor="middle">Input x</text>
<text x="50" y="215" font-size="10" text-anchor="middle">(dim D)</text>
<polygon points="100,60 220,90 220,170 100,200" fill="#57A773" opacity="0.8" />
<text x="160" y="230" font-size="12" text-anchor="middle">Encoder f_θ</text>
<rect x="240" y="115" width="40" height="30" fill="#E27D60" />
<text x="260" y="165" font-size="12" text-anchor="middle">Latent z</text>
<text x="260" y="180" font-size="10" text-anchor="middle">(dim d &lt;&lt; D)</text>
<polygon points="300,90 300,170 420,200 420,60" fill="#57A773" opacity="0.8" />
<text x="360" y="230" font-size="12" text-anchor="middle">Decoder g_φ</text>
<rect x="440" y="80" width="60" height="100" fill="#4A90D9" opacity="0.5" />
<text x="470" y="200" font-size="12" text-anchor="middle">Reconstruction x̂</text>
<line x1="530" y1="60" x2="620" y2="60" stroke="black" stroke-dasharray="4" />
<line x1="530" y1="200" x2="620" y2="200" stroke="black" stroke-dasharray="4" />
<line x1="575" y1="60" x2="575" y2="200" stroke="black" stroke-dasharray="4" />
<text x="575" y="130" font-size="12" text-anchor="middle" transform="rotate(-90 575 130)">Loss ||x - x̂||²</text>
<line x1="80" y1="130" x2="100" y2="130" stroke="black" stroke-width="2" marker-end="url(#arrow)" />
<line x1="220" y1="130" x2="240" y2="130" stroke="black" stroke-width="2" marker-end="url(#arrow)" />
<line x1="280" y1="130" x2="300" y2="130" stroke="black" stroke-width="2" marker-end="url(#arrow)" />
<line x1="420" y1="130" x2="440" y2="130" stroke="black" stroke-width="2" marker-end="url(#arrow)" />
</svg>

### Variants and Their Design Motivations

#### Undercomplete Autoencoders

The standard case where $\dim(z) < \dim(x)$, forcing compression. Without regularization, sufficiently powerful nonlinear encoders/decoders **[Inference]** can in principle learn a near-identity mapping through the bottleneck for high-capacity architectures, memorizing training data rather than learning meaningful structure — this motivates additional regularization strategies below.

#### Denoising Autoencoders (DAE)

Input is corrupted with noise $\tilde{x} = x + \epsilon$, but the target remains the clean input:

$$\mathcal{L}_{DAE} = \|x - g_\phi(f_\theta(\tilde{x}))\|^2$$

**[Confirmed]** Denoising autoencoders were introduced specifically to prevent the trivial identity-mapping failure mode by forcing the network to learn the data manifold's structure well enough to remove injected corruption, rather than merely copying input to output.

#### Sparse Autoencoders

Adds an activation sparsity penalty (e.g., KL-divergence between average neuron activation $\hat{\rho}_j$ and a target sparsity $\rho$):

$$\mathcal{L}_{sparse} = \mathcal{L}_{AE} + \beta \sum_j KL(\rho \| \hat{\rho}_j)$$

This encourages a small number of active latent units per input, useful when interpretability of individual latent dimensions matters (e.g., isolating specific visual features for inspection tasks).

#### Variational Autoencoders (VAE)

VAEs reframe the autoencoder as a probabilistic generative model. The encoder outputs parameters of a distribution $q_\phi(z|x)$ (typically Gaussian, mean $\mu$ and variance $\sigma^2$) rather than a point estimate. The training objective is the Evidence Lower Bound (ELBO):

$$\mathcal{L}_{VAE} = \underbrace{\mathbb{E}_{q_\phi(z|x)}[\log p_\theta(x|z)]}_{\text{reconstruction term}} - \underbrace{D_{KL}(q_\phi(z|x) \,\|\, p(z))}_{\text{regularization term}}$$

with $p(z)$ typically a standard normal prior $\mathcal{N}(0, I)$. The **reparameterization trick** makes sampling differentiable:

$$z = \mu + \sigma \odot \epsilon, \quad \epsilon \sim \mathcal{N}(0, I)$$

**[Confirmed]** This reparameterization is the standard mechanism that allows gradients to flow through the stochastic sampling step during backpropagation, since $\epsilon$ is treated as an external, non-differentiable noise source rather than $z$ itself being sampled directly from a distribution parameterized by the network.

The KL term regularizes the latent space to be continuous and well-structured (approximately matching the prior), which is what enables meaningful interpolation between latent points and sampling of novel outputs — a property plain autoencoders do not reliably have.

#### Contractive Autoencoders

Adds a penalty on the Frobenius norm of the encoder's Jacobian with respect to the input:

$$\mathcal{L}_{CAE} = \mathcal{L}_{AE} + \lambda \left\| \frac{\partial f_\theta(x)}{\partial x} \right\|_F^2$$

This explicitly penalizes sensitivity of the latent representation to small input perturbations, encouraging locally invariant (robust) encodings — relevant when the visual input contains sensor noise (e.g., camera Gaussian noise, JPEG artifacts).

### Representation Learning for Robotics and Vision

#### Pretraining Visual Backbones

Before large labeled datasets were ubiquitous, autoencoder-style pretraining (layer-wise stacked autoencoders) initialized deep network weights before supervised fine-tuning. **[Unverified]** This specific technique has been largely superseded in mainstream vision pipelines by contrastive self-supervised methods (SimCLR, MoCo) and masked-image modeling (MAE), though the underlying reconstruction-based representation-learning principle persists directly in MAE, which is structurally a masked-patch autoencoder.

#### Anomaly and Defect Detection

An autoencoder trained only on "normal" images (e.g., defect-free manufactured parts) learns to reconstruct that distribution well. At inference, reconstruction error localizes anomalies:

$$\text{anomaly score}(x) = \|x - g_\phi(f_\theta(x))\|^2$$

Defective regions, being out-of-distribution relative to training data, reconstruct poorly, producing high per-pixel error that can be thresholded into an anomaly heatmap. This is a standard architecture pattern in industrial visual inspection where labeled defect examples are scarce but normal examples are abundant.

#### Latent State Spaces for Control (World Models)

In model-based reinforcement learning and robotics, high-dimensional pixel observations are often compressed into a compact latent state via a VAE, over which a dynamics model and controller operate. This decouples perception (learning $z = f_\theta(image)$) from control (learning $\pi(z)$ or a dynamics model $z_{t+1} = h(z_t, a_t)$), reducing the effective state dimensionality the controller must reason over. **[Confirmed]** This encoder–dynamics–controller decomposition is the core architecture used in the "World Models" framework (Ha & Schmidhuber) and its recurrent-state-space-model descendants (e.g., PlaNet, Dreamer), where a VAE-style encoder is explicitly paired with a recurrent latent dynamics model.

### Diagram: Autoencoder Variant Selection

```mermaid
flowchart TD
    A[Representation Learning Goal] --> B{Need generative sampling / smooth latent interpolation?}
    B -->|Yes| C[Variational Autoencoder]
    B -->|No| D{Need robustness to input noise?}
    D -->|Yes, explicit noise injection| E[Denoising Autoencoder]
    D -->|Yes, via Jacobian penalty| F[Contractive Autoencoder]
    D -->|No| G{Need interpretable/sparse latent units?}
    G -->|Yes| H[Sparse Autoencoder]
    G -->|No| I[Vanilla Undercomplete Autoencoder]
    C --> J{Downstream use}
    J -->|Latent state for control/planning| K[World Model Encoder]
    J -->|Anomaly scoring| L[Reconstruction-Error Thresholding]
```

### Practical Considerations

- **Latent dimensionality selection**: too large risks the identity-mapping failure mode; too small underfits and loses task-relevant information. Cross-validate against downstream task performance (e.g., control policy reward, anomaly detection F1) rather than reconstruction loss alone, since low reconstruction error does not guarantee a *useful* representation.
- **VAE posterior collapse**: [Confirmed] a well-documented VAE failure mode where a sufficiently expressive decoder ignores the latent code entirely (relying only on its own autoregressive capacity), driving $q_\phi(z|x)$ toward the prior and making $z$ uninformative. Mitigations include KL annealing (gradually increasing the KL term's weight during training) and the $\beta$-VAE formulation, which explicitly weights the KL term as a tunable hyperparameter.
- **Reconstruction metric choice**: MSE assumes Gaussian pixel noise and tends to produce blurry reconstructions for images; perceptual losses (comparing activations in a pretrained feature extractor rather than raw pixels) often improve visual fidelity for vision-facing applications.

**Related Topics**

- Contrastive self-supervised learning (SimCLR, MoCo) vs. reconstruction-based pretraining
- Masked Autoencoders (MAE) for vision transformers
- $\beta$-VAE and disentangled representation learning
- World models and latent-space model-based reinforcement learning (Dreamer, PlaNet)
- Anomaly detection pipelines for industrial visual inspection
- Vector-quantized VAEs (VQ-VAE) and discrete latent representations