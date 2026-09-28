## Activation Functions and Loss Functions


### Overview

Activation functions and loss functions are two distinct but complementary components that determine how a neural network computes and learns. Activation functions introduce non-linearity into a network's internal computations, enabling representation of complex patterns; loss functions quantify the discrepancy between predictions and targets, providing the signal that gradient descent and backpropagation use to update weights. In predictive maintenance applications, correct selection of both is task-specific: a fault-classification network and a RUL-regression network require different activation choices at the output layer and entirely different loss functions, even when they share an identical hidden-layer architecture.

### Key Points

- **Activation functions** are applied at each layer (hidden and output) to introduce non-linearity or to shape the output into an interpretable range.
- **Loss functions** measure the error between predicted and true values and are the quantity that backpropagation differentiates to compute gradients.
- Hidden-layer activation choice (typically ReLU or a variant) is largely independent of the task; output-layer activation and loss function choice are tightly coupled and depend directly on whether the task is regression, binary classification, or multiclass classification.
- Mismatching activation and loss function pairs (e.g., using MSE loss with a softmax output) is a common implementation error that can silently produce a poorly calibrated or slow-converging model.

### Hidden-Layer Activation Functions

**Key Points**

- **ReLU** ($\max(0, x)$) is the standard default for hidden layers due to its computational simplicity and its mitigation (relative to sigmoid/tanh) of the vanishing gradient problem, since its derivative is a constant 1 for positive inputs rather than a value that shrinks toward zero at saturation.
- **Leaky ReLU** ($\max(\alpha x, x)$ for small $\alpha$, e.g., 0.01) addresses ReLU's "dying neuron" failure mode, where a unit that consistently receives negative input becomes permanently inactive (zero gradient, zero output) and stops learning.
- **Tanh** ($\frac{e^x-e^{-x}}{e^x+e^{-x}}$) is zero-centered (output in (-1,1)), which can aid optimization compared to sigmoid in certain contexts, but still suffers from saturation-driven vanishing gradients for large-magnitude inputs.
- **GELU** and **Swish**, smoother variants that approximate ReLU-like behavior while remaining differentiable at zero, have seen increasing adoption in more modern architectures, particularly in transformer-based models.

### Output-Layer Activation Functions (Task-Dependent)

| Task | Output Activation | Output Interpretation |
| --- | --- | --- |
| Regression (e.g., RUL prediction) | Linear (identity) | Unbounded continuous value |
| Binary classification (e.g., healthy vs. faulty) | Sigmoid | Probability of the positive class, in (0,1) |
| Multiclass classification (e.g., fault type) | Softmax | Probability distribution over classes, summing to 1 |
| Multi-label classification (e.g., multiple simultaneous fault indicators) | Sigmoid (applied independently per label) | Independent probability per label, each in (0,1) |

**Key Points**

- The output activation must match the mathematical structure of the target variable: an unbounded continuous RUL value requires a linear output, while a probability requires a bounded, normalized activation.
- Softmax specifically enforces that output probabilities across all classes sum to exactly 1, making it appropriate only when classes are mutually exclusive (a machine is in exactly one fault state at a time) — sigmoid applied independently per output unit is the correct choice for multi-label problems where multiple conditions can be simultaneously true.

### Loss Functions for Regression

**Key Points**

- **Mean Squared Error (MSE)**: $\frac{1}{n}\sum(y_i - \hat{y}_i)^2$ — the standard default regression loss, but sensitive to outliers since large errors are squared and thus disproportionately amplified in the gradient.
- **Mean Absolute Error (MAE)**: $\frac{1}{n}\sum|y_i - \hat{y}_i|$ — more robust to outliers than MSE, but its gradient has constant magnitude regardless of error size, which can slow convergence near the optimum.
- **Huber Loss** combines both: behaves as MSE for small errors (below a threshold $\delta$) and as MAE for large errors, offering a practical compromise between MSE's smooth gradient near the optimum and MAE's outlier robustness — a reasonable default when RUL sensor labels are believed to contain occasional labeling noise or extreme outlier values.

$$L_{\text{Huber}}(y, \hat{y}) = \begin{cases} \frac{1}{2}(y-\hat{y})^2 & |y-\hat{y}| \leq \delta \\ \delta\left(|y-\hat{y}| - \frac{1}{2}\delta\right) & \text{otherwise} \end{cases}$$

### Loss Functions for Classification

**Key Points**

- **Binary Cross-Entropy (Log Loss)**: used with a sigmoid output for binary classification, penalizing confident wrong predictions much more severely than squared error would, which produces sharper, more useful gradients for probability-based classifiers.

$$L_{\text{BCE}} = -\frac{1}{n}\sum_i\left[y_i\log(\hat{p}_i) + (1-y_i)\log(1-\hat{p}_i)\right]$$

- **Categorical Cross-Entropy**: the multiclass generalization, used with a softmax output, comparing the predicted probability distribution against a one-hot encoded true label.
- **Focal Loss**: a modification of cross-entropy that down-weights the loss contribution from easy, well-classified examples and focuses training on hard, misclassified examples — specifically designed for severe class imbalance, directly relevant to rare-fault detection in PdM where healthy examples vastly outnumber fault examples.

$$L_{\text{focal}} = -\alpha(1-\hat{p})^\gamma \log(\hat{p})$$

where $\gamma$ controls how strongly easy examples are down-weighted.

### Activation/Loss Pairing Reference

```mermaid
flowchart TD
    A[Define prediction task] --> B{Task type}
    B -->|Regression: e.g. RUL in hours| C[Output: Linear activation]
    B -->|Binary classification: e.g. healthy/faulty| D[Output: Sigmoid activation]
    B -->|Multiclass: e.g. fault type A/B/C| E[Output: Softmax activation]
    B -->|Multi-label: multiple simultaneous conditions| F[Output: independent Sigmoid per label]
    C --> G[Loss: MSE, MAE, or Huber]
    D --> H[Loss: Binary Cross-Entropy]
    E --> I[Loss: Categorical Cross-Entropy]
    F --> J[Loss: Binary Cross-Entropy per label]
    G --> K[Backpropagation computes gradients from loss]
    H --> K
    I --> K
    J --> K
```

**Example**

```python
import torch
import torch.nn as nn

# Regression head: RUL prediction
class RULRegressor(nn.Module):
    def __init__(self, n_features):
        super().__init__()
        self.net = nn.Sequential(
            nn.Linear(n_features, 64), nn.ReLU(),
            nn.Linear(64, 32), nn.ReLU(),
            nn.Linear(32, 1)  # linear output: unbounded continuous RUL
        )
    def forward(self, x):
        return self.net(x)

regressor = RULRegressor(n_features=12)
regression_loss = nn.HuberLoss(delta=1.0)  # robust to occasional label outliers

# Multiclass classification head: fault type
class FaultTypeClassifier(nn.Module):
    def __init__(self, n_features, n_classes):
        super().__init__()
        self.net = nn.Sequential(
            nn.Linear(n_features, 64), nn.ReLU(),
            nn.Linear(64, n_classes)  # raw logits; softmax applied inside the loss
        )
    def forward(self, x):
        return self.net(x)

classifier = FaultTypeClassifier(n_features=12, n_classes=4)
# nn.CrossEntropyLoss expects raw logits and internally applies softmax + NLL loss —
# applying softmax manually before this loss is a common and redundant/incorrect pairing error
classification_loss = nn.CrossEntropyLoss()
```

### Activation Function Comparison

| Activation | Range | Zero-Centered | Saturates | Common Failure Mode |
| --- | --- | --- | --- | --- |
| Sigmoid | (0, 1) | No | Yes, both tails | Vanishing gradient at saturation |
| Tanh | (-1, 1) | Yes | Yes, both tails | Vanishing gradient at saturation |
| ReLU | [0, ∞) | No | Only at 0 (negative side) | Dying neuron (permanently zero output) |
| Leaky ReLU | (-∞, ∞) | No | No | Reduces but does not eliminate dying-neuron risk |
| Softmax | (0,1), sums to 1 | No | N/A (normalized jointly) | Only valid for mutually exclusive classes |

### Common Pitfalls

- Using MSE loss for a classification task, or cross-entropy loss for a regression task — a fundamental task/loss mismatch that will either fail to train meaningfully or optimize the wrong objective entirely.
- Applying a softmax activation manually before a loss function (such as PyTorch's `CrossEntropyLoss`) that already internally applies softmax, effectively applying softmax twice and distorting the resulting gradients.
- Using standard cross-entropy loss (without class weighting or a focal-loss variant) on a severely imbalanced PdM fault dataset, allowing the loss to be dominated by the abundant healthy-class examples.
- Choosing sigmoid or tanh activations throughout a deep hidden-layer stack without considering ReLU-family alternatives, unnecessarily increasing susceptibility to the vanishing gradient problem as network depth grows.

**Related Topics**

- Perceptrons and Multilayer Networks
- Backpropagation and Gradient Descent
- Handling Imbalanced Datasets
- Regression and Classification Fundamentals
- Recurrent Neural Networks (LSTM/GRU) for Sequential Sensor Data
- Weight Initialization Strategies (Xavier/Glorot, He Initialization)
- Convolutional Neural Networks for Spectrogram and Vibration Analysis