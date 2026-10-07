## Interpretability of Convolutional Features


### Overview

Interpretability techniques attempt to explain what a trained CNN has learned and why it produces a specific prediction — addressing the "black box" characterization of deep networks. In robotics and safety-relevant vision applications (autonomous navigation, industrial inspection, medical/human-interaction contexts), interpretability serves practical purposes beyond curiosity: debugging failure modes, verifying a model attends to legitimate task-relevant features rather than spurious correlations, and building justified trust before deployment.

### Categories of Interpretability Techniques

Interpretability methods for CNNs broadly split into: (1) techniques that visualize what individual filters/neurons have learned to detect, independent of any specific input, and (2) techniques that explain a specific prediction by attributing importance to regions of a specific input image.

```mermaid
flowchart TD
    A[CNN Interpretability] --> B[Feature Visualization: what does a neuron detect?]
    A --> C[Attribution: why did the model predict this, for this image?]
    B --> B1[Activation Maximization]
    B --> B2[Filter Visualization]
    C --> C1[Gradient-based: Saliency Maps, Grad-CAM]
    C --> C2[Perturbation-based: Occlusion Sensitivity, LIME]
    C --> C3[Backpropagation-based: Guided Backprop, Integrated Gradients]
```

### Feature Visualization: Activation Maximization

Rather than examining real images, activation maximization synthesizes an input image (typically via gradient ascent starting from random noise) that maximally activates a specific neuron, channel, or layer:

$$x^* = \arg\max_x a_{l,c}(x) - \lambda R(x)$$

where $a_{l,c}(x)$ is the activation of channel $c$ in layer $l$ for input $x$, and $R(x)$ is a regularization term (e.g., total variation, frequency penalties) preventing the optimization from producing high-frequency noise patterns that technically maximize activation but are visually uninterpretable and unrepresentative of natural image statistics.

**[Confirmed]** Without regularization, naive gradient ascent on pixel values to maximize a neuron's activation typically converges to adversarial-noise-like patterns rather than semantically meaningful images, since the unconstrained optimization exploits any pixel pattern that increases activation regardless of visual plausibility — this documented failure mode is precisely why regularization terms (jitter, blurring, frequency penalties, or transformation-robustness constraints as in the "Lucid"/DeepDream lineage of techniques) are standard components of practical activation maximization pipelines rather than an optional refinement.

**[Confirmed]** Empirically, activation maximization applied to early convolutional layers tends to produce simple patterns (edges, colors, textures, oriented gratings), while later layers produce increasingly complex, object-part-like or object-like patterns — this progression is consistent with, and offered as visual evidence for, the general finding that CNNs learn a hierarchy from low-level to high-level features across depth.

### Filter/Kernel Visualization

For the first convolutional layer specifically, the learned kernel weights can be directly visualized as small images (since first-layer kernels operate directly on raw RGB pixel input, their weight values are directly interpretable as pixel intensities). **[Confirmed]** First-layer filters in CNNs trained on natural images are commonly found to resemble classical hand-crafted feature detectors — oriented edge detectors and color-opponent blob detectors similar in character to Gabor filters — a widely replicated empirical observation across many independently trained CNN architectures on natural image datasets. This direct visualization does not extend straightforwardly to deeper layers, since deeper-layer kernel weights operate on already-abstracted feature maps rather than raw pixels, making raw weight visualization far less directly interpretable at depth (motivating activation-maximization-based approaches instead).

### Attribution Methods: Explaining a Specific Prediction

#### Saliency Maps (Vanilla Gradient)

The simplest attribution method: compute the gradient of the predicted class score with respect to input pixels, indicating how sensitive the prediction is to small perturbations at each pixel:

$$S(x) = \left|\frac{\partial y_c}{\partial x}\right|$$

**[Confirmed]** Vanilla gradient saliency maps are documented to often produce visually noisy, scattered attribution patterns that do not always cleanly align with semantically meaningful object regions, a limitation attributed in the interpretability literature partly to the gradient's sensitivity to local, high-frequency variation in the loss landscape rather than reflecting a smoothly attributable notion of "importance" — this specific limitation motivated several refinements.

#### Guided Backpropagation and SmoothGrad

**Guided backpropagation** modifies the standard backward pass through ReLU layers to only propagate positive gradients where the forward activation was also positive, producing visually sharper attribution maps than vanilla gradients, though **[Unverified]** the precise theoretical justification for why this modification produces more visually compelling maps, versus whether it fully preserves faithfulness to the actual model computation, has been a subject of some debate in the interpretability research literature rather than a fully settled matter. **SmoothGrad** averages saliency maps computed over multiple noisy copies of the input, empirically reducing the visual noisiness of vanilla gradient maps by exploiting the averaging effect across perturbed inputs.

#### Grad-CAM (Gradient-weighted Class Activation Mapping)

**[Confirmed]** Grad-CAM produces a coarse localization heatmap by computing gradients of the target class score with respect to the feature maps of a chosen convolutional layer (typically the last convolutional layer before pooling/classification), using these gradients to compute per-channel importance weights, then forming a weighted combination of the layer's feature maps:

$$\alpha_k^c = \frac{1}{Z}\sum_i\sum_j \frac{\partial y^c}{\partial A_{ij}^k}, \qquad L_{Grad\text{-}CAM}^c = \text{ReLU}\left(\sum_k \alpha_k^c A^k\right)$$

The final ReLU is applied because the method is specifically interested in features with a *positive* influence on the class of interest; the resulting heatmap, while spatially coarse (matching the resolution of the chosen convolutional layer, typically much lower than the input image and upsampled for visualization), is widely used precisely because it does not require any architectural modification or retraining and can be applied to a network already trained for standard classification — this practicality is a major reason for Grad-CAM's widespread adoption relative to methods requiring specialized architectures.

#### Diagram: Grad-CAM Pipeline (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 650 240">
<text x="325" y="24" font-size="16" text-anchor="middle" font-weight="bold">Grad-CAM Pipeline (svg_diagram)</text>
<rect x="30" y="80" width="100" height="100" fill="#4A90D9" />
<text x="80" y="200" font-size="11" text-anchor="middle">Input image</text>
<line x1="130" y1="130" x2="200" y2="130" stroke="black" marker-end="url(#arG)" />
<rect x="200" y="90" width="90" height="80" fill="#57A773" />
<text x="245" y="200" font-size="11" text-anchor="middle">Conv layer activations</text>
<line x1="290" y1="130" x2="350" y2="130" stroke="black" marker-end="url(#arG)" />
<text x="320" y="115" font-size="9" text-anchor="middle">gradient</text>
<rect x="350" y="110" width="60" height="40" fill="#E27D60" />
<text x="380" y="200" font-size="11" text-anchor="middle">Class score y_c</text>
<line x1="245" y1="90" x2="245" y2="60" stroke="black" stroke-dasharray="4" marker-end="url(#arG)" />
<text x="245" y="50" font-size="9" text-anchor="middle">backprop gradient to weight channels</text>
<line x1="450" y1="130" x2="510" y2="130" stroke="black" marker-end="url(#arG)" />
<rect x="510" y="90" width="90" height="80" fill="none" stroke="black" />
<circle cx="555" cy="130" r="35" fill="#E27D60" opacity="0.5" />
<text x="555" y="200" font-size="11" text-anchor="middle">Heatmap overlay</text>

</svg>

### Perturbation-Based Attribution

#### Occlusion Sensitivity

Systematically occludes (masks/blacks out) different regions of the input image and measures the resulting change in the model's predicted class score; regions whose occlusion causes a large drop in score are inferred to be important for the prediction. **[Confirmed]** This is a model-agnostic technique in the sense that it requires no gradient access or specific architectural assumptions, only the ability to query the model's output for modified inputs, but is computationally expensive relative to gradient-based methods since it requires a separate forward pass for each occluded image region.

#### LIME (Local Interpretable Model-agnostic Explanations)

Approximates the model's local decision behavior around a specific input by fitting a simple, interpretable surrogate model (e.g., linear regression) to the predictions of the original (complex) model on perturbed versions of that input, using the surrogate's learned weights as an approximate explanation of feature importance for that specific prediction. **[Confirmed]** As the name indicates, LIME's explanation is explicitly *local* — valid only in the immediate vicinity of the specific input being explained — and model-agnostic, since it treats the underlying model purely as a black-box function to be queried, making it applicable to any classifier including but not limited to CNNs.

### Faithfulness and Limitations of Interpretability Methods

**[Confirmed]** A significant and actively researched concern in the interpretability literature is that saliency-based attribution methods do not always faithfully reflect the actual computation the model performs to reach its prediction; several published sanity-check studies have shown that some popular saliency methods produce visually similar attribution maps even when model parameters are substantially randomized or when the target class label is changed, which would not be expected if the attribution genuinely reflected the trained model's class-specific reasoning — this is a documented, non-trivial caveat that applies to at least some methods and should inform how much weight is placed on a given interpretability output as ground truth for model reasoning, rather than treating any single attribution map as definitively establishing why a model made a decision.

**[Inference]** Given this documented faithfulness concern, a robotics practitioner using interpretability tools for safety-relevant validation (e.g., verifying a defect-detection model attends to actual defect regions rather than spurious correlated background cues) should treat attribution maps as a diagnostic aid supporting further investigation (e.g., targeted testing on cases designed to distinguish genuine feature use from spurious correlation) rather than as conclusive proof of correct or incorrect model reasoning on their own.

### Method Selection Guide

```mermaid
flowchart TD
    A[Interpretability Goal] --> B{Understand what a specific neuron/filter detects, independent of any image?}
    B -->|Yes| C[Activation Maximization / Filter Visualization]
    A --> D{Explain a specific prediction on a specific image?}
    D -->|Yes, fast, no architecture constraints, coarse localization acceptable| E[Grad-CAM]
    D -->|Yes, need sharper pixel-level detail, aware of faithfulness caveats| F[Guided Backprop / SmoothGrad]
    D -->|Yes, model-agnostic, willing to pay compute cost| G[Occlusion Sensitivity or LIME]
    A --> H{Need to validate model doesn't rely on spurious features before deployment?}
    H -->|Yes| I[Combine attribution methods with targeted counterfactual test cases, not attribution alone]
```

### Relevance to Robotics Deployment

**[Inference]** Interpretability techniques are increasingly used as part of pre-deployment validation in safety- or reliability-sensitive robotics vision applications — for example, checking whether a part-defect classifier attends to the actual defect region versus an incidental correlated background feature (such as a particular conveyor belt lighting artifact that happened to correlate with defective parts in the training set) — though given the documented faithfulness limitations of attribution methods, this is best treated as one component of a broader validation process (including out-of-distribution testing, targeted counterfactual evaluation, and traditional held-out test set performance) rather than a standalone certification of model correctness.

**Related Topics**

- Adversarial examples and their relationship to gradient-based attribution
- Spurious correlation and shortcut learning in deep vision models
- Out-of-distribution detection for deployed vision systems
- Concept-based interpretability (e.g., TCAV, concept activation vectors)
- Model debugging workflows combining interpretability with targeted testing
- Attention visualization in Vision Transformers as an analogous interpretability approach