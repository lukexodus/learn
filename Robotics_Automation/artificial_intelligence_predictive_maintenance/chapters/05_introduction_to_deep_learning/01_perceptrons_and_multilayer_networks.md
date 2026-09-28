## Perceptrons and Multilayer Networks


### Overview

The perceptron is the foundational computational unit of neural networks: a simple model that computes a weighted sum of inputs and applies a threshold or activation function to produce an output. Multilayer networks (Multilayer Perceptrons, MLPs) stack many such units into layers, enabling the representation of complex, non-linear relationships that a single perceptron cannot capture. In predictive maintenance, MLPs form the basic building block from which more specialized deep learning architectures (CNNs for spectral/image-like sensor data, LSTMs for sequential data) are derived, making a solid grasp of the perceptron and MLP mechanics prerequisite to understanding deep learning-based PdM systems.

### Key Points

- A single perceptron computes $\hat{y} = \phi(w^Tx + b)$, where $w$ is a weight vector, $b$ is a bias term, and $\phi$ is an activation function.
- A single-layer perceptron can only represent **linearly separable** decision boundaries — a fundamental limitation formally established by Minsky and Papert's analysis of the XOR problem.
- Stacking perceptrons into multiple layers (an MLP) with non-linear activation functions allows the network to approximate arbitrarily complex non-linear functions, per the **Universal Approximation Theorem**.
- Training an MLP requires the **backpropagation** algorithm to compute gradients of the loss with respect to every weight in the network, which are then used to update weights via gradient descent.

### The Single Perceptron

**Key Points**

- Originally formulated (Rosenblatt, 1958) as a binary linear classifier using a step-function activation: output is 1 if $w^Tx + b > 0$, else 0.
- Modern usage typically replaces the step function with a differentiable activation (sigmoid, ReLU) to allow gradient-based training, since the step function's derivative is zero almost everywhere and provides no useful gradient signal.
- Training a perceptron (in its classical form) adjusts weights based on misclassified examples via the perceptron learning rule: $w \leftarrow w + \eta(y - \hat{y})x$, which is guaranteed to converge if and only if the data is linearly separable.

### The Linear Separability Limitation

**Key Points**

- A single perceptron can only correctly classify data that can be separated by a single linear decision boundary (a hyperplane in the feature space).
- The classic counterexample is the **XOR problem**: no single straight line can separate the two classes of the XOR function, demonstrating that a single-layer perceptron cannot represent even this simple non-linear logical function.
- This limitation, formally analyzed by Minsky and Papert in 1969, historically contributed to a significant slowdown in neural network research funding and interest (part of what is often referred to as an "AI winter") until the popularization of multilayer architectures and backpropagation in the 1980s.
- The practical PdM relevance: many real fault-detection boundaries in sensor-feature space are inherently non-linear (e.g., a bearing fault signature may only manifest as an unusual *combination* of vibration frequency and temperature, not a simple linear threshold on either alone), which is precisely why single perceptrons are insufficient and multilayer architectures are needed.

### Multilayer Perceptron (MLP) Architecture

**Key Points**

- An MLP consists of an **input layer** (one node per feature), one or more **hidden layers** (each composed of multiple perceptron-like units), and an **output layer** (sized and activated according to the task: single sigmoid unit for binary classification, softmax layer for multiclass, linear unit for regression).
- Each hidden layer applies a linear transformation followed by a non-linear activation function: $h^{(l)} = \phi(W^{(l)}h^{(l-1)} + b^{(l)})$.
- The non-linearity of the activation function at each layer is what enables the network, as a whole, to represent non-linear decision boundaries and functions — stacking purely linear layers without non-linear activations would collapse mathematically into an equivalent single linear layer, providing no additional representational power.

### Common Activation Functions

| Activation | Formula | Typical Use | Key Property |
| --- | --- | --- | --- |
| Sigmoid | $\frac{1}{1+e^{-x}}$ | Binary classification output layer | Output bounded in (0,1), interpretable as probability |
| Softmax | $\frac{e^{x_i}}{\sum_j e^{x_j}}$ | Multiclass classification output layer | Outputs sum to 1, interpretable as class probabilities |
| ReLU | $\max(0, x)$ | Hidden layers (most common default) | Computationally cheap, mitigates vanishing gradient vs. sigmoid |
| Tanh | $\frac{e^x - e^{-x}}{e^x + e^{-x}}$ | Hidden layers (less common now than ReLU) | Output bounded in (-1,1), zero-centered |
| Linear (identity) | $x$ | Regression output layer | Unbounded output for continuous targets (e.g., RUL) |

**Key Points**

- **ReLU (Rectified Linear Unit)** is the most widely used hidden-layer activation in modern practice due to its computational simplicity and its tendency to mitigate the vanishing gradient problem that more severely affects sigmoid and tanh activations in deep networks.
- Sigmoid and tanh activations saturate for large-magnitude inputs (their gradient approaches zero), which can slow or stall learning in deep networks — a key motivation for ReLU's popularity in hidden layers, though ReLU introduces its own known failure mode ("dying ReLU," where a unit becomes permanently inactive) that variants like Leaky ReLU are designed to address.

### The Universal Approximation Theorem

**Key Points**

- States that a feedforward network with a single hidden layer containing a finite (but potentially very large) number of units, using a suitable non-linear activation function, can approximate any continuous function on a compact input domain to arbitrary precision.
- This is a theoretical existence result, not a practical training guarantee: it says such a network *exists*, but says nothing about how many units are required, nor whether gradient-based training will actually find the parameters that achieve this approximation.
- In practice, deeper networks (more layers, each with fewer units) are often more parameter-efficient at representing complex functions than a single very wide hidden layer, though the precise tradeoffs are architecture- and problem-dependent. [Inference: the specific depth/width tradeoff that performs best for a given PdM feature set and dataset size cannot be determined analytically and requires empirical validation.]

### Backpropagation and Training

**Key Points**

- Backpropagation computes the gradient of the loss function with respect to every weight in the network by applying the chain rule of calculus backward from the output layer to the input layer.
- Weight updates follow gradient descent (or a variant such as Adam, which adapts the learning rate per-parameter): $W \leftarrow W - \eta \nabla_W L$, where $\eta$ is the learning rate.
- Training proceeds over multiple **epochs** (full passes through the training data), typically using **mini-batch gradient descent** (updating weights based on small batches of examples rather than the full dataset at once) to balance computational efficiency with gradient estimate stability.

**Example**

```python
import torch
import torch.nn as nn
import torch.optim as optim

class MLPFaultClassifier(nn.Module):
    """MLP for classifying machine health state from tabular sensor features."""
    def __init__(self, n_features, n_hidden1=64, n_hidden2=32, n_classes=4):
        super().__init__()
        self.layer1 = nn.Linear(n_features, n_hidden1)
        self.layer2 = nn.Linear(n_hidden1, n_hidden2)
        self.output = nn.Linear(n_hidden2, n_classes)
        self.relu = nn.ReLU()

    def forward(self, x):
        x = self.relu(self.layer1(x))
        x = self.relu(self.layer2(x))
        return self.output(x)  # raw logits; softmax applied internally by loss function

model = MLPFaultClassifier(n_features=12, n_classes=4)
criterion = nn.CrossEntropyLoss()  # applies softmax + cross-entropy internally
optimizer = optim.Adam(model.parameters(), lr=1e-3)

# Conceptual training loop
# for epoch in range(n_epochs):
#     for X_batch, y_batch in train_loader:
#         optimizer.zero_grad()
#         outputs = model(X_batch)
#         loss = criterion(outputs, y_batch)
#         loss.backward()      # backpropagation: compute gradients
#         optimizer.step()     # gradient descent step: update weights
```

### Information Flow Through an MLP

```mermaid
flowchart LR
    A[Input: sensor features] --> B[Hidden Layer 1: Linear + ReLU]
    B --> C[Hidden Layer 2: Linear + ReLU]
    C --> D[Output Layer: Linear/Sigmoid/Softmax]
    D --> E[Prediction: fault class or RUL value]
    E -.->|Compute loss vs. true label| F[Loss Function]
    F -.->|Backpropagation: chain rule| C
    F -.->|Backpropagation: chain rule| B
    F -.->|Backpropagation: chain rule| A
```

### MLPs in the Predictive Maintenance Context

**Key Points**

- MLPs are well-suited to tabular, fixed-length feature vectors derived from sensor signals (e.g., statistical summary features: RMS, kurtosis, crest factor, spectral peak frequencies) but do not natively exploit the sequential or spatial structure present in raw time-series or spectrogram data.
- For raw sequential sensor data, recurrent architectures (LSTM, GRU) or 1D Convolutional Neural Networks are generally preferred over a plain MLP, since they can directly exploit temporal structure that an MLP would otherwise have to learn from scratch, with no such structure built into the architecture.
- MLPs remain a strong, computationally efficient baseline for both RUL regression and fault classification when working from well-engineered tabular features, and are often used as the final classification/regression "head" attached after a CNN or LSTM feature extractor in more complex hybrid architectures.

### Common Pitfalls

- Using a single perceptron (or an MLP with no non-linear activation in the hidden layers) for a problem with a genuinely non-linear decision boundary, resulting in a model no more expressive than simple linear/logistic regression despite the added complexity.
- Selecting network depth and width by intuition alone rather than validating through cross-validation, given that the Universal Approximation Theorem provides no practical guidance on sizing.
- Neglecting to apply feature scaling before training an MLP, which — as a gradient-descent-optimized model — is sensitive to poorly conditioned, unscaled input features and may converge slowly or unreliably as a result.
- Overlooking regularization (dropout, weight decay, early stopping) for MLPs trained on the comparatively small labeled datasets typical of PdM fault classification, risking significant overfitting given the model's high parameter count relative to available data.

**Related Topics**

- Backpropagation and Gradient Descent Optimization in Depth
- Convolutional Neural Networks for Spectrogram and Vibration Analysis
- Recurrent Neural Networks (LSTM/GRU) for Sequential Sensor Data
- Regularization Techniques
- Feature Scaling and Normalization
- Activation Function Selection and the Vanishing Gradient Problem
- Regression and Classification Fundamentals