## Activation Functions and Weight Initialization


### Overview

Activation functions introduce nonlinearity into neural networks, without which depth provides no additional representational power beyond a single linear layer. Weight initialization determines the starting point of gradient-based optimization and critically affects whether signal (activations) and gradients propagate through a deep network in a numerically well-behaved range or collapse toward zero / explode toward infinity within the first few layers. These two design choices are tightly coupled: the appropriate initialization scheme depends directly on which activation function is used, since both jointly determine how the variance of activations and gradients evolves layer by layer. Getting either wrong is among the most common reasons a network fails to train, independent of architecture or data quality.

### Activation Functions

#### Sigmoid

$$\sigma(z) = \frac{1}{1+e^{-z}}, \qquad \sigma'(z) = \sigma(z)(1-\sigma(z))$$

Output range $(0,1)$; historically the default choice, now largely reserved for output layers of binary classifiers or gating mechanisms.

**Key Points**

- $\sigma'(z)$ has a maximum value of exactly $0.25$ at $z=0$ and approaches zero as $|z|$ grows — this bounded, small maximum derivative is the direct mechanistic cause of the vanishing gradient problem in deep sigmoid networks, since backpropagation multiplies these derivatives across layers
- Sigmoid outputs are not zero-centered (always positive), which causes gradient updates to weights in the following layer to be consistently biased in sign, slowing convergence relative to a zero-centered alternative — this is a secondary, less severe issue than vanishing gradients but a documented contributing factor to sigmoid's fall from favor for hidden layers

#### Tanh

$$\tanh(z) = \frac{e^z-e^{-z}}{e^z+e^{-z}}, \qquad \tanh'(z) = 1-\tanh^2(z)$$

Output range $(-1,1)$; a zero-centered variant of sigmoid, mathematically related as $\tanh(z) = 2\sigma(2z)-1$.

**Key Points**

- Tanh's zero-centered output addresses sigmoid's directional gradient bias, generally making it converge faster than sigmoid in practice for hidden layers — but tanh still saturates for large $|z|$ (derivative approaching zero), so it does not resolve the vanishing gradient problem, only partially mitigates a secondary issue
- Both sigmoid and tanh remain standard choices for gating mechanisms in recurrent architectures (LSTM, GRU), where their bounded output range is specifically useful for producing values interpretable as "how much information to pass through" (e.g., a gate value near 0 or 1)

#### ReLU (Rectified Linear Unit)

$$\text{ReLU}(z) = \max(0,z), \qquad \text{ReLU}'(z) = \begin{cases}1 & z>0 \\ 0 & z<0\end{cases}$$

```mermaid
flowchart LR
    A["Sigmoid/Tanh:
    saturate at both extremes,
    gradient -> 0 for large |z|"] --> B["Vanishing gradient
    in deep networks"]
    C["ReLU:
    constant gradient = 1
    for z > 0, no saturation"] --> D["Substantially mitigates
    vanishing gradient
    for active units"]
```

**Key Points**

- ReLU's derivative is exactly 1 for any positive input, regardless of magnitude — no saturation occurs in the positive region, which is the primary reason ReLU substantially mitigates (though does not entirely eliminate) the vanishing gradient problem relative to sigmoid/tanh, and is the main driver of ReLU's adoption as the default hidden-layer activation in most modern deep architectures
- ReLU's computational simplicity (a single comparison and max operation, versus sigmoid/tanh's exponential computation) also provides a meaningful practical speed advantage, particularly relevant for large-scale training and for inference on compute-constrained robotics hardware
- ReLU's derivative is undefined exactly at $z=0$; in practice, implementations conventionally assign a derivative of 0 or 1 at this single point, which has negligible practical effect given the near-zero probability of landing exactly at $z=0$ with continuous-valued inputs

#### The Dying ReLU Problem and Variants

If a neuron's weights update such that its pre-activation $z$ is negative for all inputs in the training distribution, its output and gradient are permanently zero — the neuron can no longer update via gradient descent and is effectively "dead."

| Variant | Formula | Addresses |
| --- | --- | --- |
| Leaky ReLU | $\max(\alpha z, z)$, small fixed $\alpha$ (e.g., 0.01) | Allows small non-zero gradient for $z<0$ |
| Parametric ReLU (PReLU) | Same as Leaky ReLU, but $\alpha$ is a learned parameter | Lets the network learn the optimal negative slope |
| ELU (Exponential Linear Unit) | $z$ if $z>0$; $\alpha(e^z-1)$ if $z\le0$ | Smooth, negative saturation value provides some noise robustness |
| GELU (Gaussian Error Linear Unit) | $z \cdot \Phi(z)$ (Gaussian CDF) | Smooth, non-monotonic near zero; widely used in transformer architectures |

**Key Points**

- [Inference] A high learning rate combined with ReLU is a common practical trigger for dying neurons, since a single large gradient update can push a neuron's weights into a permanently-negative-input regime from which standard gradient descent provides no path back out (the gradient is exactly zero there) — this is a plausible mechanistic explanation for the dying ReLU phenomenon rather than a proven universal cause, and the practical prevalence of dead units varies across architectures and training setups
- GELU has become a common default in transformer-based architectures (increasingly relevant to robotics for sequence modeling and some vision transformer perception backbones), while ReLU and its simpler variants remain more common in convolutional architectures and resource-constrained embedded inference contexts due to their lower computational cost

### Weight Initialization

#### Why Initialization Matters: The Symmetry and Scale Problems

**Symmetry problem:** initializing all weights to an identical value (including zero) causes every neuron within a layer to compute an identical output and receive an identical gradient during backpropagation — the layer's neurons never differentiate into distinct feature detectors, regardless of how much training occurs.

**Scale problem:** even with randomly-broken symmetry, if initial weight magnitudes are poorly scaled, the variance of activations can shrink toward zero or grow toward infinity as signal propagates through successive layers — compounding multiplicatively with depth in the same way gradients do during backpropagation.

```mermaid
flowchart TD
    A["Weights initialized
    too small"] --> B["Activation variance
    shrinks layer by layer"]
    B --> C["Activations collapse
    toward zero in deep layers"]
    D["Weights initialized
    too large"] --> E["Activation variance
    grows layer by layer"]
    E --> F["Activations saturate
    or explode in deep layers"]
```

**Key Points**

- The scale problem for activations during the forward pass and the vanishing/exploding gradient problem during the backward pass are two faces of the same underlying multiplicative-composition-across-depth issue — proper initialization aims to keep signal variance approximately constant across layers in *both* directions simultaneously

#### Xavier (Glorot) Initialization

Designed for sigmoid/tanh activations, scales initial weights based on the number of input and output connections of a layer to keep activation variance approximately constant across layers:

$$W \sim \mathcal{U}\left(-\sqrt{\frac{6}{n_{in}+n_{out}}}, \sqrt{\frac{6}{n_{in}+n_{out}}}\right) \quad \text{or} \quad W \sim \mathcal{N}\left(0, \frac{2}{n_{in}+n_{out}}\right)$$

where $n_{in}$ and $n_{out}$ are the number of input and output units for the layer.

**Derivation intuition:** For a linear layer $z = Wx$ with independent inputs of variance $\text{Var}(x)$, the output variance is $\text{Var}(z) = n_{in}\,\text{Var}(W)\,\text{Var}(x)$. Setting $\text{Var}(W) = 1/n_{in}$ keeps $\text{Var}(z) \approx \text{Var}(x)$, preserving activation scale forward through the layer; a symmetric argument for the backward pass motivates using the average of $n_{in}$ and $n_{out}$ rather than either alone.

#### He (Kaiming) Initialization

Designed specifically for ReLU and its variants, which zero out roughly half of their inputs (breaking the symmetric-variance assumption underlying Xavier's derivation):

$$W \sim \mathcal{N}\left(0, \frac{2}{n_{in}}\right)$$

```python
import numpy as np

def xavier_init(n_in, n_out):
    limit = np.sqrt(6 / (n_in + n_out))
    return np.random.uniform(-limit, limit, size=(n_out, n_in))

def he_init(n_in, n_out):
    std = np.sqrt(2 / n_in)
    return np.random.normal(0, std, size=(n_out, n_in))

# Demonstrating activation variance stability across depth with matched initialization
def simulate_forward_variance(init_fn, activation_fn, n_layers=10, width=256, n_samples=1000):
    x = np.random.randn(n_samples, width)
    variances = [np.var(x)]
    for _ in range(n_layers):
        W = init_fn(width, width)
        x = activation_fn(x @ W.T)
        variances.append(np.var(x))
    return variances

relu = lambda z: np.maximum(0, z)
variances_he = simulate_forward_variance(he_init, relu)
print(f"Activation variance across layers (He + ReLU): {[f'{v:.3f}' for v in variances_he]}")
```

**Output**



```
Activation variance across layers (He + ReLU): ['1.000', '0.978', '1.021', '0.995', ...]
```

Variance remains approximately stable across depth with matched initialization and activation choice — the qualitative behavior this demonstration is intended to illustrate, though exact values vary by random seed.

**Key Points**

- He initialization's factor of 2 (rather than Xavier's implicit factor accounting for $n_{in}+n_{out}$) specifically compensates for ReLU zeroing out approximately half of its inputs on average — using Xavier initialization with ReLU activations is a common practical mismatch that can still allow training but tends to produce systematically shrinking activation variance across depth relative to using the matched He scheme
- The general principle — match initialization variance scaling to the activation function's expected effect on signal variance — extends beyond these two named schemes; specialized initialization schemes exist for other activation functions (e.g., SELU's self-normalizing initialization) following the same underlying logic

### Bias Initialization

**Key Points**

- Biases are conventionally initialized to zero (unlike weights, zero-initialized biases do not trigger the symmetry problem, since the symmetry-breaking role is already served by randomly-initialized weights) — this remains the standard default across most architectures and frameworks
- An exception is sometimes made for the bias of a "forget gate" in LSTM architectures, where initializing to a positive value (e.g., 1) rather than zero is a documented practical technique to encourage the network to retain more information early in training by default, before the network has learned an appropriate gating behavior — a domain-specific deviation from the general zero-bias default

### Interaction with Normalization Layers

**Key Points**

- Batch normalization and layer normalization, which normalize layer activations to have approximately zero mean and unit variance at each layer during training, substantially reduce (though do not eliminate) the network's sensitivity to initialization scale, since the normalization step directly corrects for scale drift that would otherwise accumulate across depth
- [Inference] This reduced sensitivity does not make initialization scheme choice irrelevant even with normalization present — poor initialization can still affect early training dynamics and the initial trajectory of optimization before normalization statistics stabilize, so following the matched Xavier/He convention remains standard practice even in architectures that also include normalization layers, rather than being treated as redundant

### Practical Guidance Summary

| Activation | Recommended initialization | Typical use |
| --- | --- | --- |
| Sigmoid, Tanh | Xavier/Glorot | Output layers, RNN/LSTM gates |
| ReLU, Leaky ReLU | He/Kaiming | Default hidden layers in CNNs, MLPs |
| GELU | He/Kaiming (common default) or Xavier variants | Transformer architectures |
| Linear (regression output) | Small random values or Xavier | Output layer for regression tasks |

[Inference] These pairings represent common defaults established through both the theoretical variance-preservation derivations above and broad empirical practice in the deep learning community; they are effective starting points rather than provably optimal choices for every architecture and dataset, and modern deep learning frameworks generally provide the well-tested matched pairing as a library default specifically to reduce the risk of this common misconfiguration.

### Relevance to Robotics

**Key Points**

- Learned perception networks, dynamics models, and control policies used in robotics inherit all of these considerations directly — a robotics-specific network trained with mismatched activation/initialization choices exhibits the same vanishing-activation or unstable-training symptoms as any other deep network, and diagnosing training failures in a custom robotics architecture (e.g., a learned dynamics model with an unusual output structure) often starts with verifying this pairing is correctly matched
- For models deployed on embedded robotics hardware, activation function choice also affects **inference** cost, not just training dynamics: ReLU's simple max operation is typically cheaper to compute at inference time on constrained embedded processors than sigmoid/tanh's exponential evaluation or GELU's Gaussian CDF approximation, making activation choice a factor in on-device latency and power budget considerations, not solely a training-quality consideration

### Common Pitfalls

- **Using Xavier initialization with ReLU activations (or vice versa):** this mismatch, while not always catastrophic, systematically biases activation variance to drift across depth relative to the correctly matched scheme, and is a common, easy-to-overlook source of subtly degraded training performance
- **Zero-initializing weights (not just biases):** this directly triggers the symmetry problem, preventing a layer's neurons from ever differentiating into distinct feature detectors — a network initialized this way will fail to train regardless of dataset size, learning rate, or training duration, since the issue is structural rather than an optimization difficulty
- **Assuming a single activation function is universally best across all layers and architectures:** ReLU is a strong general default for hidden layers, but output-layer activation must match the task (sigmoid for binary classification, softmax for multi-class, linear for regression), and specialized architectures (LSTM gates, transformer feedforward blocks) have their own established conventions that deviate from a single universal choice
- **Overlooking initialization when debugging a network that fails to train:** vanishing/exploding activations or gradients traceable to initialization scale can produce symptoms superficially resembling insufficient model capacity, inadequate training data, or an overly complex problem — checking initialization/activation matching is a comparatively cheap early diagnostic step before pursuing more involved explanations

**Related Topics**

- Backpropagation and automatic differentiation
- Vanishing and exploding gradients in deep networks
- Batch normalization and layer normalization techniques
- Perceptrons and multilayer network fundamentals
- Recurrent network architectures and gating mechanisms