## Interpretable CNN Architectures for Fault Diagnosis

### Overview

Interpretable CNN architectures for fault diagnosis address a core deployment barrier of deep learning-based predictive maintenance: standard CNNs function as black boxes, producing fault classifications without an accompanying, human-verifiable explanation of which input evidence drove the prediction. In safety-critical and maintenance-cost-sensitive contexts, maintenance engineers and reliability teams typically need to understand *why* a model flagged a specific fault — both to build justified trust in the system and to diagnose cases where the model's reasoning may be unreliable or based on spurious correlations rather than genuine fault physics. This reference covers both post-hoc explanation methods applicable to any trained CNN and architectural approaches that build interpretability in by design.

### Why Interpretability Matters in Fault Diagnosis

**Key Points**

- **Trust and adoption**: Maintenance personnel are more likely to act on a model's fault flag, particularly for costly interventions (unscheduled downtime, part replacement), when they can see supporting evidence rather than a bare classification output — interpretability is often a practical adoption prerequisite, not merely a nice-to-have.
- **Spurious correlation detection**: A model can achieve high validation accuracy while relying on data artifacts (sensor calibration quirks specific to certain units, dataset collection procedure artifacts) rather than genuine fault-related signal — interpretability methods help surface such cases before deployment, complementing but not replacing the robustness testing and leakage-detection practices covered elsewhere.
- **Regulatory and safety documentation**: Some industrial and safety-critical PdM deployments require documented justification for automated maintenance decisions, for which interpretability outputs can provide supporting evidence, though the specific regulatory requirements vary substantially by industry and jurisdiction [Unverified — regulatory requirements should be confirmed against the specific applicable industry standards rather than assumed generically].

### Post-Hoc Explanation Methods

#### Class Activation Mapping (CAM) and Grad-CAM

Class Activation Mapping methods produce a heatmap over the input (time-domain signal, spectrogram, or scalogram) indicating which regions most strongly influenced the network's prediction for a specific class, computed from the final convolutional layer's feature maps and their contribution to the class score.

**Grad-CAM** generalizes CAM to standard CNN architectures without requiring a specific global-average-pooling-based architecture, using gradients of the target class score with respect to the final convolutional layer's feature maps to weight each feature map's contribution:

$$\alpha_k^c = \frac{1}{Z} \sum_{t} \frac{\partial y^c}{\partial A_t^k}, \qquad L_{\text{Grad-CAM}}^c = \text{ReLU}\left(\sum_k \alpha_k^c A^k\right)$$

where $A^k$ is the $k$-th feature map of the final convolutional layer, $y^c$ is the score for target class $c$, and $\alpha_k^c$ is the importance weight for feature map $k$.

**Key Points**

- Produces a localization map directly overlayable on the input signal or spectrogram, showing which time regions (for 1D-CNN) or time-frequency regions (for 2D-CNN on spectrograms) the network weighted most heavily for its prediction — for vibration fault diagnosis, this allows direct visual comparison against known fault-characteristic frequency bands or impulsive event locations.
- Applicable to any trained CNN without architectural modification or retraining, making it a practical first-line interpretability tool for existing models.
- Resolution of the resulting heatmap is limited by the spatial/temporal resolution of the final convolutional layer (typically coarser than the input due to preceding pooling/striding), which can limit fine-grained localization precision.

#### Saliency Maps and Gradient-Based Attribution

Computes the gradient of the output class score with respect to each input element directly, producing a per-input-position sensitivity map indicating which specific input values most influence the prediction:

$$S_i = \left| \frac{\partial y^c}{\partial x_i} \right|$$

- **Vanilla gradients**: Simple and fast to compute, but can produce noisy, visually difficult-to-interpret maps due to gradient saturation effects in deep networks.
- **Integrated Gradients**: Addresses some vanilla gradient limitations by integrating gradients along a path from a baseline (e.g., all-zero) input to the actual input, generally producing smoother, more reliable attribution maps at the cost of additional computation (multiple forward/backward passes along the integration path).
- **SmoothGrad**: Averages saliency maps computed over multiple noisy versions of the input, reducing visual noise in the resulting attribution map.

#### SHAP (SHapley Additive exPlanations)

Applies cooperative game theory (Shapley values) to attribute a model's prediction to individual input features, providing theoretically grounded attribution with desirable properties (local accuracy, consistency) not guaranteed by simpler gradient-based methods.

- For CNN-based fault diagnosis, SHAP can be applied at the level of individual raw input time steps/frequency bins (computationally expensive for high-dimensional raw signal input) or at the level of extracted/intermediate features, trading computational cost against attribution granularity.
- DeepSHAP and GradientSHAP variants provide computationally tractable approximations suited to deep network architectures, avoiding the combinatorial cost of exact Shapley value computation.

#### LIME (Local Interpretable Model-Agnostic Explanations)

Approximates the CNN's local decision boundary around a specific prediction with an interpretable surrogate model (typically linear), fit on perturbed versions of the input and their corresponding model predictions — model-agnostic (applicable to any classifier, not CNN-specific) but generally considered less theoretically grounded than SHAP, and sensitive to the specific perturbation scheme used.

### Architecturally Interpretable Approaches

#### Attention-Based Interpretability

Incorporating attention mechanisms (see Sequence Modeling Fundamentals and Attention Mechanisms for Multi-Sensor Fusion) directly into the architecture provides interpretability as a natural byproduct of the model's computation — attention weights indicate which time steps, sensors, or frequency regions the model weighted most heavily, without requiring a separate post-hoc explanation step.

- **Caveat on attention-as-explanation**: There is an active methodological debate regarding whether attention weights constitute a faithful explanation of model reasoning versus merely correlating with, but not causally reflecting, the actual basis for a prediction — attention-based interpretability should be treated as a useful diagnostic signal rather than a definitive causal explanation [Inference — this caveat reflects an open methodological question in the interpretability literature rather than a settled consensus].

#### Prototype-Based Architectures

Architectures explicitly designed to classify by comparing input regions against a set of learned "prototype" patterns (representative examples of each fault class's characteristic signature), with the classification decision transparently expressed as "this input region resembles prototype X, associated with fault class Y" — providing case-based, example-grounded explanations more directly interpretable to domain experts than abstract feature-map activations.

#### Physically-Constrained or Physics-Informed Architectures

Incorporating known fault physics directly into the architecture — for example, constraining certain filters or channels to align with known bearing/gear characteristic fault frequencies, or combining a learned CNN component with an explicit physics-based feature extraction stage — provides interpretability through architectural design rather than post-hoc explanation, at the cost of requiring domain-specific architectural customization rather than a general-purpose off-the-shelf CNN.

### Comparison Table

| Method | Requires Architecture Modification | Computational Cost | Output Granularity | Theoretical Grounding |
| --- | --- | --- | --- | --- |
| Grad-CAM | No | Low | Coarse (final-layer resolution) | Heuristic, widely validated empirically |
| Saliency / Integrated Gradients | No | Low–Moderate | Fine (input resolution) | Moderate (IG has axiomatic justification) |
| SHAP | No | High (exact); Moderate (approximations) | Fine, feature-level | Strong (game-theoretic axioms) |
| LIME | No | Moderate | Fine, local surrogate model | Weaker, perturbation-scheme-dependent |
| Attention mechanisms | Yes (built into architecture) | Low (byproduct of forward pass) | Depends on attention granularity | Debated faithfulness |
| Prototype-based | Yes (architecture redesign) | Low (inference-time) | Case-based, example-grounded | Interpretable by design |

### Mermaid: Interpretability Method Selection

```mermaid
flowchart TD
    A[Trained CNN fault diagnosis model] --> B{Can architecture be modified/retrained?}
    B -->|No, existing deployed model| C{Post-hoc method priority}
    B -->|Yes, in development| D{Interpretability-by-design desired?}
    C -->|Fast, visual heatmap| E[Grad-CAM]
    C -->|Theoretically grounded attribution| F[SHAP / Integrated Gradients]
    D -->|Yes| G{Domain physics knowledge available?}
    D -->|No, post-hoc sufficient| C
    G -->|Yes| H[Physics-informed / constrained architecture]
    G -->|No, general case-based reasoning| I[Prototype-based architecture]
    E --> J[Validate explanation against known fault physics]
    F --> J
    H --> J
    I --> J
```

### Example: Grad-CAM for 1D-CNN Vibration Classifier

```python
import torch
import torch.nn.functional as F

class GradCAM1D:
    def __init__(self, model, target_layer):
        self.model = model
        self.target_layer = target_layer
        self.gradients = None
        self.activations = None

        target_layer.register_forward_hook(self._save_activation)
        target_layer.register_full_backward_hook(self._save_gradient)

    def _save_activation(self, module, input, output):
        self.activations = output.detach()

    def _save_gradient(self, module, grad_input, grad_output):
        self.gradients = grad_output[0].detach()

    def generate(self, input_tensor, target_class):
        self.model.zero_grad()
        output = self.model(input_tensor)
        class_score = output[:, target_class]
        class_score.backward()

        # Global-average the gradients over the temporal dimension to get channel weights
        weights = self.gradients.mean(dim=2, keepdim=True)  # (batch, channels, 1)
        cam = (weights * self.activations).sum(dim=1)        # (batch, temporal_len)
        cam = F.relu(cam)

        # Normalize and upsample to input resolution for overlay
        cam = cam / (cam.max(dim=1, keepdim=True)[0] + 1e-8)
        cam_upsampled = F.interpolate(
            cam.unsqueeze(1), size=input_tensor.size(-1), mode="linear", align_corners=False
        )
        return cam_upsampled.squeeze(1)  # (batch, input_length)

# Usage: identify target_layer as the last conv layer before global pooling
grad_cam = GradCAM1D(model, target_layer=model.features[-4])  # adjust index to last conv layer
sample_input = torch.randn(1, 1, 2048, requires_grad=True)
heatmap = grad_cam.generate(sample_input, target_class=2)
print(f"Heatmap shape: {heatmap.shape}")  # (1, 2048) — aligned to input signal length
```

### Common Pitfalls

- Treating a post-hoc explanation (Grad-CAM heatmap, SHAP values) as a definitive causal account of the model's true internal reasoning rather than an approximation with its own methodological limitations and assumptions — explanations should inform and support human judgment, not be taken as unconditionally authoritative.
- Applying Grad-CAM heatmap interpretation without domain expert validation against known fault-frequency characteristics — an interpretability output that superficially "looks reasonable" should still be checked against established fault physics knowledge before being trusted as evidence of correct model reasoning.
- Relying solely on attention weights as an explanation without acknowledging the ongoing methodological debate regarding attention's faithfulness as a causal explanation, particularly in contexts (regulatory documentation, high-stakes maintenance decisions) where explanation reliability genuinely matters.
- Using interpretability methods only for post-deployment debugging rather than as a standard part of pre-deployment validation, missing an opportunity to catch spurious correlation reliance (e.g., a model relying on a data collection artifact rather than genuine fault signal) before it manifests as a production failure.
- Assuming an architecturally interpretable approach (attention, prototype-based) automatically outperforms post-hoc methods in practice — interpretability quality, not just its architectural origin, should be validated (e.g., against domain expert judgment or known ground-truth fault characteristics) rather than assumed superior by design alone [Inference — comparative interpretability quality is an active area of methodological research rather than a settled ranking].

**Related Topics**

- One Dimensional CNNs for Vibration Signal Classification
- Two Dimensional CNNs on Time Frequency Representations
- Model Robustness Testing
- Uncertainty Quantification in RUL Estimates
- Multi Sensor Fusion with CNNs