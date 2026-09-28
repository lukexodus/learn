## Attention Visualization for Deep Learning Models

### Overview

Attention visualization refers to the set of techniques used to inspect and render the attention weights computed by attention-based deep learning architectures (primarily Transformers, but also attention-augmented CNNs and RNNs) in order to make model decision processes interpretable to humans. In the context of predictive maintenance, attention visualization is applied to models that consume multivariate sensor time series, vibration spectrograms, thermal images, or textual maintenance logs, allowing engineers to see which timesteps, sensor channels, frequency bands, or tokens the model weighted most heavily when producing a fault classification, remaining-useful-life (RUL) estimate, or anomaly score.

### Key Points

- Attention weights are produced by the scaled dot-product attention mechanism, where a query vector is compared against key vectors to produce a probability distribution (via softmax) over value vectors.
- These probability distributions can be extracted directly from the model's forward pass and rendered as heatmaps, overlays, or graphs without requiring any additional training or surrogate modeling — this distinguishes attention visualization from post-hoc explainability methods like SHAP or LIME.
- [Inference] Because attention weights reflect learned correlations rather than causal relationships, high attention on a sensor channel does not guarantee that channel is causally responsible for a predicted failure; this is an active area of debate in interpretability research (see Jain & Wallace, "Attention is not Explanation," 2019).
- In multi-head attention, each head may specialize in different patterns (e.g., one head tracking short-term vibration spikes, another tracking slow thermal drift), so visualizing a single averaged attention map can obscure important structure.
- For predictive maintenance dashboards, attention visualization is often the primary interpretability layer shown to non-ML maintenance engineers because it maps intuitively onto "what the model was looking at."

### Mathematical Foundation

The core attention computation, from which visualized weights are derived:

$$Attention(Q, K, V) = \text{softmax}\left(\frac{QK^T}{\sqrt{d_k}}\right)V$$

The matrix that gets visualized is the attention weight matrix $A = \text{softmax}\left(\frac{QK^T}{\sqrt{d_k}}\right)$, of shape $(n, n)$ for self-attention over a sequence of length $n$, or $(n_q, n_k)$ for cross-attention between a query sequence of length $n_q$ and a key/value sequence of length $n_k$.

For a single attention head $h$ at layer $l$, the weight assigned by query position $i$ to key position $j$ is:

$$A^{(l,h)}_{i,j} = \frac{\exp(q_i \cdot k_j / \sqrt{d_k})}{\sum_{j'=1}^{n} \exp(q_i \cdot k_{j'} / \sqrt{d_k})}$$

This is the raw quantity extracted for visualization. Since $\sum_j A_{i,j} = 1$ for each $i$, each row of the attention matrix forms a valid probability distribution over key positions, which is why heatmap and row-normalized bar-chart representations are natural.

### Extraction Techniques

**Hook-based extraction (PyTorch)**

The most common approach registers a forward hook on the attention module to capture the softmax output before it is discarded:

```python
import torch

attention_maps = {}

def get_attention_hook(layer_name):
    def hook(module, input, output):
        # output[1] typically holds attn_weights when
        # need_weights=True and average_attn_weights=False
        attention_maps[layer_name] = output[1].detach().cpu()
    return hook

# Registering on a multi-head attention block
handle = model.encoder.layers[0].self_attn.register_forward_hook(
    get_attention_hook("layer_0")
)

with torch.no_grad():
    output = model(sensor_window_tensor)

handle.remove()
attn = attention_maps["layer_0"]  # shape: (batch, heads, seq_len, seq_len)
```

**Direct return from model forward pass**

Many Hugging Face Transformers-based implementations expose attentions directly:

```python
outputs = model(input_ids, output_attentions=True)
attentions = outputs.attentions  # tuple of (num_layers) tensors,
                                  # each (batch, heads, seq_len, seq_len)
```

For custom predictive-maintenance Transformers operating on sensor windows rather than tokens, the same `output_attentions` pattern is commonly reimplemented manually since these models are rarely built on pretrained NLP backbones.

### Visualization Techniques

**1. Heatmap over the attention matrix**

The rawest visualization: a 2D heatmap where rows are query timesteps and columns are key timesteps, color intensity representing weight magnitude. Useful for identifying periodic attention patterns (e.g., attention re-peaking at a bearing's rotational frequency).

**2. Sequence overlay / saliency stripe**

For time-series sensor data, a single row of the attention matrix (attention from the final/classification timestep to all prior timesteps) is overlaid directly on the raw signal plot as a colored background band — this is the most common visualization in predictive maintenance dashboards since it directly answers "which moments in this vibration trace mattered."

**3. Bipartite / flow diagrams**

Connects query tokens to key tokens with edges whose thickness or opacity is proportional to attention weight. More common in NLP (maintenance log analysis) than continuous sensor data, since it works best with discrete tokens.

**4. Head-wise small multiples**

A grid of heatmaps, one per attention head, allowing an engineer to see whether different heads specialize (e.g., one head attending to vibration amplitude spikes, another to temperature ramp segments).

**5. Rollout and flow aggregation**

Since raw attention from a single layer is often noisy or diffuse, "Attention Rollout" (Abnar & Zuidema, 2020) recursively multiplies attention matrices across layers, accounting for the residual connection, to produce a single aggregated relevance map:

$$\tilde{A}^{(l)} = 0.5A^{(l)} + 0.5I$$



$$Rollout = \tilde{A}^{(L)} \cdot \tilde{A}^{(L-1)} \cdots \tilde{A}^{(1)}$$

The $0.5I$ term accounts for the residual/skip connection carrying information forward unchanged, which raw attention alone does not capture.

### Illustration: Attention Overlay on Sensor Signal (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260">
<text x="360" y="20" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Attention Overlay on Vibration Signal (svg_diagram)</text>
<rect x="60" y="40" width="60" height="150" fill="#dbeafe" />
<rect x="120" y="40" width="60" height="150" fill="#eff6ff" />
<rect x="180" y="40" width="60" height="150" fill="#eff6ff" />
<rect x="240" y="40" width="60" height="150" fill="#bfdbfe" />
<rect x="300" y="40" width="60" height="150" fill="#93c5fd" />
<rect x="360" y="40" width="60" height="150" fill="#60a5fa" />
<rect x="420" y="40" width="60" height="150" fill="#3b82f6" />
<rect x="480" y="40" width="60" height="150" fill="#93c5fd" />
<rect x="540" y="40" width="60" height="150" fill="#dbeafe" />
<rect x="600" y="40" width="60" height="150" fill="#eff6ff" />

<polyline points="60,120 90,110 120,130 150,90 180,140 210,100 240,150 270,80 300,160 330,60 360,170 390,50 420,175 450,70 480,140 510,100 540,120 570,110 600,125 630,115" fill="none" stroke="`#1e3a8a`" stroke-width="2" />

<line x1="60" y1="200" x2="660" y2="200" stroke="#333" stroke-width="1" />
<text x="360" y="220" text-anchor="middle" font-size="12" font-family="sans-serif">time (sensor window)</text>

<text x="420" y="235" text-anchor="middle" font-size="11" font-family="sans-serif" fill="`#1e3a8a`">↑ peak attention region</text>

<line x1="420" y1="228" x2="420" y2="195" stroke="`#1e3a8a`" stroke-width="1" />

<rect x="500" y="245" width="12" height="12" fill="#3b82f6" />
<text x="518" y="255" font-size="10" font-family="sans-serif">high attention</text>
<rect x="610" y="245" width="12" height="12" fill="#eff6ff" stroke="#ccc" />
<text x="628" y="255" font-size="10" font-family="sans-serif">low</text>
</svg>

### Architecture-Specific Considerations

**Temporal Fusion Transformer (TFT) for RUL prediction**

TFT (Lim et al., 2021) exposes interpretable multi-head attention specifically designed for time-series forecasting. Its attention weights can be averaged across heads (unlike standard Transformers, where averaging can be misleading) because TFT uses a shared value projection across heads, making the averaged interpretation weights more directly comparable.

**Graph Attention Networks (GAT) for sensor networks**

When sensor readings across a machine (multiple accelerometers, thermocouples) are modeled as graph nodes, GAT attention coefficients $\alpha_{ij}$ indicate how much a node $i$ (e.g., bearing sensor) relies on neighbor $j$ (e.g., adjacent shaft sensor), and are visualized as weighted graph edges rather than sequence heatmaps.

**Vision Transformers (ViT) on thermal/spectrogram images**

For models processing vibration spectrograms or thermal camera images as patch sequences, attention rollout is projected back onto the original 2D image grid, producing a class-activation-style heatmap over the spectrogram — directly comparable to Grad-CAM outputs from CNN-based approaches.

### Comparison with Other XAI Techniques

| Aspect | Attention Visualization | Grad-CAM | SHAP |
| --- | --- | --- | --- |
| Requires model access | Yes (internal activations) | Yes (gradients) | No (black-box compatible) |
| Computational cost | Low (already computed in forward pass) | Low-moderate | High (many perturbations/coalitions) |
| Applicable architectures | Attention-based only | CNNs primarily | Any model |
| Faithfulness guarantee | [Unverified] Debated in literature | Moderate, gradient-dependent | Theoretically grounded (Shapley values) |
| Typical use in predictive maintenance | Sensor timestep/channel relevance | Spectrogram/thermal image region relevance | Feature-level tabular relevance |

### Example: Rendering an Attention Heatmap

```python
import matplotlib.pyplot as plt
import seaborn as sns

# attn shape: (heads, seq_len, seq_len), single batch item
def plot_attention_heads(attn, sensor_labels=None, layer_idx=0):
    num_heads = attn.shape[0]
    fig, axes = plt.subplots(1, num_heads, figsize=(4 * num_heads, 4))
    for h in range(num_heads):
        sns.heatmap(
            attn[h].numpy(),
            ax=axes[h],
            cmap="viridis",
            cbar=h == num_heads - 1,
            xticklabels=sensor_labels if sensor_labels else "auto",
            yticklabels=sensor_labels if sensor_labels else "auto",
        )
        axes[h].set_title(f"Layer {layer_idx}, Head {h}")
    plt.tight_layout()
    return fig
```

### Failure Case Flow: Diagnosing Misleading Attention

```mermaid
flowchart TD
    A[Extract attention weights] --> B{Attention diffuse across all timesteps?}
    B -->|Yes| C[Check for over-smoothing: too many layers or heads averaging out signal]
    B -->|No, sharp peak| D{Peak aligns with domain-known fault signature?}
    D -->|Yes| E[High confidence: attention supports interpretability claim]
    D -->|No| F[Investigate: possible spurious correlation or shortcut learning]
    C --> G[Apply Attention Rollout instead of raw single-layer weights]
    F --> H[Cross-validate with Grad-CAM or SHAP for corroboration]
```

### Limitations and Caveats

- [Inference] Attention weights indicate where the model allocated representational focus, not necessarily what causally drove the output; a high-attention timestep can coincide with, rather than cause, a fault signature.
- Multi-head averaging can wash out specialization; visualizing all heads individually is generally preferred for diagnostic purposes over a single averaged map.
- In deep Transformer stacks, attention in later layers tends to become more diffuse and less directly interpretable without rollout-style aggregation.
- Attention visualization does not by itself validate model correctness — it should be triangulated with domain expert review and, where feasible, gradient- or perturbation-based methods for corroboration.

**Related Topics**

- Attention Rollout and Layer-wise Relevance Propagation (LRP)
- Grad-CAM and Grad-CAM++ for CNN-based Fault Classifiers
- SHAP and LIME for Model-Agnostic Feature Attribution
- Temporal Fusion Transformers for Remaining Useful Life Estimation
- Graph Attention Networks for Multi-Sensor Fusion
- Counterfactual Explanations for Predictive Maintenance Alerts
- Calibration and Uncertainty Quantification in Deep Learning Predictions