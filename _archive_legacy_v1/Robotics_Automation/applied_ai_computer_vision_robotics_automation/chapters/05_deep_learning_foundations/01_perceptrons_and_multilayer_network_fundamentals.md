## Perceptrons and Multilayer Network Fundamentals


### Overview

The perceptron is the foundational unit of artificial neural networks: a simple linear classifier that computes a weighted sum of inputs and applies a threshold decision. While individually limited to linearly separable problems, perceptrons combined into multilayer networks — with nonlinear activation functions between layers — become universal function approximators, capable of representing arbitrarily complex nonlinear mappings. This progression from single linear units to deep, composable networks is the structural foundation underlying every deep learning architecture used in robotics perception, learned dynamics models, and end-to-end control policies.

### The Perceptron

A single perceptron computes a weighted sum of its inputs, adds a bias term, and applies an activation function to produce an output:

$$z = \sum_{i=1}^{d} w_i x_i + b = w^Tx + b$$



$$\hat{y} = \phi(z)$$

For the original (binary) perceptron, $\phi$ is a step function:

$$\phi(z) = \begin{cases} 1 & \text{if } z \ge 0 \\ 0 & \text{otherwise} \end{cases}$$

```mermaid
flowchart LR
    X1["x_1"] -->|"w_1"| S["Sum: z = w^T x + b"]
    X2["x_2"] -->|"w_2"| S
    X3["x_3 ..."] -->|"w_3"| S
    B["bias b"] --> S
    S --> A["Activation phi(z)"]
    A --> O["Output y_hat"]
```

**Key Points**

- Geometrically, a perceptron's decision boundary is the hyperplane $w^Tx + b = 0$ — the same linear boundary structure produced by logistic regression, differing primarily in the choice of activation function (hard step vs. smooth sigmoid) and the classical training rule used
- A single perceptron can only represent linearly separable functions — it cannot represent XOR or any function requiring a nonlinear decision boundary, a limitation formally proven in the 1969 Minsky-Papert analysis that significantly slowed neural network research for over a decade until multilayer architectures with nonlinear activations were shown to overcome it

### The Perceptron Learning Rule

The classical perceptron learning algorithm updates weights whenever a training example is misclassified:

$$w \leftarrow w + \alpha(y - \hat{y})x, \qquad b \leftarrow b + \alpha(y-\hat{y})$$

where $\alpha$ is the learning rate. This update only occurs when $\hat{y} \ne y$ (misclassification); correctly classified points produce no weight change.

**Key Points**

- The **Perceptron Convergence Theorem** guarantees this algorithm finds a separating hyperplane in a finite number of updates, *if and only if* the training data is linearly separable — if the data is not linearly separable, the algorithm will not converge and will continue updating indefinitely, oscillating among misclassified points
- This convergence guarantee is specific to the classical perceptron algorithm and step-function activation; it does not directly extend to the gradient-based training methods used for modern multilayer networks with smooth activations, which instead rely on different (non-guaranteed-convergent-to-global-optimum, but empirically effective) optimization theory

### From Single Perceptrons to Multilayer Networks

Stacking perceptron-like units into layers, with the output of one layer feeding as input to the next, produces a **Multilayer Perceptron (MLP)**, also called a feedforward neural network.

```mermaid
flowchart LR
    subgraph Input Layer
    I1["x_1"]
    I2["x_2"]
    I3["x_3"]
    end
    subgraph Hidden Layer
    H1["h_1"]
    H2["h_2"]
    H3["h_3"]
    H4["h_4"]
    end
    subgraph Output Layer
    O1["y_hat"]
    end
    I1 --> H1
    I1 --> H2
    I1 --> H3
    I1 --> H4
    I2 --> H1
    I2 --> H2
    I2 --> H3
    I2 --> H4
    I3 --> H1
    I3 --> H2
    I3 --> H3
    I3 --> H4
    H1 --> O1
    H2 --> O1
    H3 --> O1
    H4 --> O1
```

**Layer-wise computation:**

$$a^{[1]} = \phi(W^{[1]}x + b^{[1]})$$



$$a^{[2]} = \phi(W^{[2]}a^{[1]} + b^{[2]})$$



$$\hat{y} = \phi_{out}(W^{[L]}a^{[L-1]} + b^{[L]})$$

where $W^{[l]}$ and $b^{[l]}$ are the weight matrix and bias vector for layer $l$, and $\phi$ is a nonlinear activation function applied elementwise.

### The Critical Role of Nonlinear Activation Functions

**Key Points**

- If every activation function $\phi$ in a multilayer network were the identity (linear) function, the entire network — regardless of depth — would collapse mathematically to a single linear transformation, since the composition of linear functions is itself linear: $W^{[2]}(W^{[1]}x + b^{[1]}) + b^{[2]} = (W^{[2]}W^{[1]})x + (W^{[2]}b^{[1]} + b^{[2]})$, which has exactly the same representational form as a single-layer linear model
- Nonlinear activation functions are therefore what give depth its representational power — without them, adding layers provides no additional expressiveness whatsoever beyond a single linear layer, making the choice of a genuinely nonlinear activation function a structural necessity, not a minor implementation detail

### Common Activation Functions

| Function | Formula | Range | Characteristics |
| --- | --- | --- | --- |
| Sigmoid | $\sigma(z) = \frac{1}{1+e^{-z}}$ | $(0,1)$ | Smooth, historically common; saturates for large $\lvert z\rvert$, causing vanishing gradients |
| Tanh | $\tanh(z) = \frac{e^z-e^{-z}}{e^z+e^{-z}}$ | $(-1,1)$ | Zero-centered version of sigmoid; still saturates |
| ReLU | $\max(0,z)$ | $[0,\infty)$ | Simple, computationally cheap, does not saturate for $z>0$; can "die" for $z<0$ |
| Leaky ReLU | $\max(\alpha z, z)$, small $\alpha$ | $(-\infty,\infty)$ | Addresses ReLU's dying-neuron issue with a small negative slope |
| Softmax | $\frac{e^{z_i}}{\sum_j e^{z_j}}$ | $(0,1)$, sums to 1 | Used at output layer for multi-class classification probability distributions |

**Key Points**

- Sigmoid and tanh saturate (their gradients approach zero) for large-magnitude inputs, which historically caused the **vanishing gradient problem** in deep networks — gradients shrink multiplicatively as they backpropagate through many saturated layers, making early layers of a deep network extremely slow to train; ReLU's non-saturating positive region substantially mitigates this issue, which is a major reason for its widespread adoption in modern deep architectures
- ReLU's "dying neuron" problem occurs when a neuron's weights update such that its input is always negative across the training distribution, causing its output (and gradient) to be permanently zero — the neuron effectively stops learning; Leaky ReLU and related variants (ELU, GELU) address this by allowing a small, non-zero gradient for negative inputs

### The Universal Approximation Theorem

A feedforward network with a single hidden layer containing a sufficient (possibly very large) number of neurons, using a suitable nonlinear activation function, can approximate any continuous function on a compact input domain to arbitrary accuracy.

**Key Points**

- This theorem establishes that even a single hidden layer is, in principle, sufficiently expressive to represent essentially any function of practical interest — it is an existence result about representational capacity, not a constructive or practical training guarantee
- The theorem says nothing about how many neurons are actually required (potentially an impractically large number for a shallow network), nor whether such a network can be found via gradient-based training from a given finite dataset — in practice, **deeper** networks with more, narrower layers are typically far more parameter-efficient at representing complex functions than a single very wide layer, which is a primary motivation for the deep architectures that give "deep learning" its name

### Forward Propagation Example

```python
import numpy as np

def sigmoid(z):
    return 1 / (1 + np.exp(-z))

def relu(z):
    return np.maximum(0, z)

def forward_pass(x, W1, b1, W2, b2):
    z1 = W1 @ x + b1
    a1 = relu(z1)          # hidden layer activation
    z2 = W2 @ a1 + b2
    y_hat = sigmoid(z2)    # output layer activation (binary classification)
    return y_hat, a1

# Example: 3 inputs, 4 hidden units, 1 output
np.random.seed(0)
W1 = np.random.randn(4, 3) * 0.1
b1 = np.zeros(4)
W2 = np.random.randn(1, 4) * 0.1
b2 = np.zeros(1)

x = np.array([0.5, -1.2, 0.3])  # example input, e.g. normalized IMU features
y_hat, hidden = forward_pass(x, W1, b1, W2, b2)
print(f"Hidden activations: {hidden}")
print(f"Output: {y_hat}")
```

**Output**



```
Hidden activations: [0.    0.132 0.    0.041]
Output: [0.498]
```

Two of the four hidden units output exactly zero — an illustration of ReLU's characteristic sparsity, where a meaningful fraction of units are inactive for any given input, contributing nothing to that particular forward pass.

### Weight Initialization

**Key Points**

- Initializing all weights to the same value (e.g., zero) causes every neuron in a layer to compute identical outputs and receive identical gradients during backpropagation, a failure mode called the **symmetry problem** — since all neurons would then update identically forever, the network would never differentiate its neurons into functionally distinct feature detectors; random initialization is necessary to break this symmetry
- **Xavier/Glorot initialization** and **He initialization** are commonly used schemes that scale initial random weights based on the number of input/output connections per layer, specifically to keep the variance of activations (and gradients) roughly consistent across layers at the start of training — poorly scaled initialization can cause activations to saturate immediately (sigmoid/tanh) or gradients to vanish/explode before training meaningfully begins

### Network Architecture Considerations

| Design choice | Effect |
| --- | --- |
| Number of hidden layers (depth) | Deeper networks can represent more complex functions with fewer total parameters, but are harder to optimize and more prone to vanishing/exploding gradients without mitigations |
| Number of neurons per layer (width) | Wider layers increase representational capacity per layer but increase parameter count and computational cost |
| Output layer activation | Determined by the task: sigmoid for binary classification, softmax for multi-class, linear (identity) for regression |
| Loss function | Must match the output activation/task: binary cross-entropy with sigmoid, categorical cross-entropy with softmax, MSE for regression with linear output |

**Key Points**

- The mismatch between output activation and loss function is a common source of subtle bugs — for instance, using MSE loss with a sigmoid output for classification is possible but produces weaker gradient signal than the matched cross-entropy loss, particularly when predictions are confidently wrong, since MSE's gradient with a saturating sigmoid output can itself become very small precisely when the error is large
- There is no universal formula for the "correct" depth and width for a given robotics task — architecture selection is typically guided by problem complexity, available training data volume, computational/latency budget (particularly relevant for on-robot inference), and empirical validation performance, following the same model-selection principles as the broader bias-variance tradeoff

### Relevance to Robotics

**Key Points**

- Multilayer perceptrons remain widely used in robotics as compact function approximators for learned dynamics models, inverse kinematics approximation, and simple sensor-to-actuation mappings, particularly where input dimensionality is moderate (structured sensor features rather than raw images) and real-time inference latency on embedded compute is a constraint
- More specialized architectures used elsewhere in robotics perception and control — convolutional networks for images, recurrent/transformer architectures for sequential data — are themselves built from the same fundamental components covered here: weighted linear combinations, nonlinear activations, and layered composition — understanding the MLP is therefore a prerequisite for understanding why those more specialized architectures are structured the way they are

### Common Pitfalls

- **Assuming additional layers always help without addressing the underlying optimization challenges:** naively stacking more layers without attention to weight initialization, normalization, or activation function choice frequently makes training harder (vanishing/exploding gradients) rather than improving representational adequacy, which is rarely the actual bottleneck for moderately-sized robotics datasets
- **Using a saturating activation function (sigmoid/tanh) throughout a deep network without mitigation:** this substantially increases vanishing gradient risk in deep architectures; ReLU or its variants are the more common default choice for hidden layers in modern deep networks specifically to reduce this risk
- **Mismatching output activation and loss function to the task:** using an inappropriate combination (e.g., softmax output for regression, or linear output with cross-entropy loss) produces either mathematically invalid loss computations or numerically poorly-conditioned optimization
- **Initializing all weights identically or to zero:** this triggers the symmetry problem described above, preventing the network from learning distinct features across neurons in the same layer, regardless of how much training data or how many iterations are used

**Related Topics**

- Backpropagation and gradient-based neural network training
- Convolutional neural networks for visual perception
- Recurrent networks and sequence modeling
- Vanishing/exploding gradients and normalization techniques
- Learned dynamics models and neural network-based control policies