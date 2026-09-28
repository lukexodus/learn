## Backpropagation and Gradient Descent

### Overview

Backpropagation and gradient descent together form the core training algorithm for neural networks: gradient descent is the optimization procedure that iteratively adjusts model parameters to minimize a loss function, and backpropagation is the specific, computationally efficient algorithm for computing the gradients that gradient descent requires, applying the chain rule of calculus backward through a network's layers. Every deep learning model used in predictive maintenance — from a simple MLP fault classifier to a complex LSTM-based RUL estimator — is trained via this mechanism, making it foundational to understanding how, and how reliably, these models learn.

### Key Points

- **Gradient descent** iteratively updates parameters in the direction that most steeply decreases the loss function: $\theta \leftarrow \theta - \eta \nabla_\theta L$.
- **Backpropagation** is the algorithm that efficiently computes $\nabla_\theta L$ — the gradient of the loss with respect to every parameter in the network — by propagating error signals backward from the output layer using the chain rule.
- The **learning rate** ($\eta$) controls the step size of each update and is one of the most consequential hyperparameters in neural network training.
- Practical variants (SGD with momentum, RMSProp, Adam) modify the basic gradient descent update rule to improve convergence speed and stability, and are used far more commonly than vanilla gradient descent in practice.

### Gradient Descent Fundamentals

**Key Points**

- The loss function $L(\theta)$ quantifies how poorly the current model parameters $\theta$ fit the training data; gradient descent seeks parameter values that minimize it.
- The gradient $\nabla_\theta L$ points in the direction of steepest *increase* of the loss; the update rule therefore moves in the *negative* gradient direction to decrease loss.
- **Batch gradient descent** computes the gradient using the entire training set for each update — accurate but computationally expensive and memory-intensive for large PdM sensor datasets.
- **Stochastic Gradient Descent (SGD)** computes the gradient using a single training example per update — computationally cheap per step but produces noisy, high-variance gradient estimates.
- **Mini-batch gradient descent** computes the gradient using a small batch (e.g., 32–256 examples) per update, and is the standard default in practice, balancing computational efficiency against gradient estimate stability.

### The Learning Rate

**Key Points**

- Too small a learning rate causes slow convergence, potentially requiring an impractically large number of training epochs to reach an acceptable loss.
- Too large a learning rate can cause the optimization to overshoot minima, oscillate, or diverge entirely, with the loss increasing rather than decreasing across iterations.
- **Learning rate schedules** (step decay, exponential decay, cosine annealing) reduce the learning rate over the course of training, allowing large initial steps for fast early progress and smaller later steps for fine-grained convergence near a minimum.
- **Learning rate warmup** (gradually increasing the learning rate from a small value at the start of training) is commonly used to stabilize training in the earliest iterations, particularly for larger or more complex architectures.

### Backpropagation: The Chain Rule Applied to Networks

For a network with loss $L$, layer output $h^{(l)} = \phi(z^{(l)})$ where $z^{(l)} = W^{(l)}h^{(l-1)} + b^{(l)}$, backpropagation computes the gradient with respect to each layer's weights by propagating an error term backward:

$$\delta^{(l)} = \left(W^{(l+1)T}\delta^{(l+1)}\right) \odot \phi'(z^{(l)})$$



$$\frac{\partial L}{\partial W^{(l)}} = \delta^{(l)} \left(h^{(l-1)}\right)^T$$

where $\delta^{(l)}$ is the error term at layer $l$, and $\odot$ denotes elementwise multiplication.

**Key Points**

- The algorithm proceeds in two passes: a **forward pass** computes and stores each layer's output (needed later for gradient computation), and a **backward pass** propagates error terms from the output layer back to the input layer, computing each layer's weight gradients along the way.
- This backward propagation of the chain rule is what makes gradient computation computationally tractable for networks with potentially millions of parameters — computing each parameter's gradient independently from scratch would be prohibitively expensive by comparison.
- Modern deep learning frameworks (PyTorch, TensorFlow) implement backpropagation automatically via **automatic differentiation**, so practitioners rarely need to derive or implement the chain-rule computations by hand.

### Forward and Backward Pass Flow

```mermaid
flowchart TB
    subgraph Forward Pass
    A[Input x] --> B[Layer 1: z1 = W1x + b1, h1 = phi z1]
    B --> C[Layer 2: z2 = W2h1 + b2, h2 = phi z2]
    C --> D[Output: prediction y_hat]
    D --> E[Loss L y, y_hat]
    end
    subgraph Backward Pass
    E -.->|dL/dy_hat| F[Compute delta at output layer]
    F -.->|chain rule through W2, phi'| G[delta at Layer 2, compute dL/dW2]
    G -.->|chain rule through W1, phi'| H[delta at Layer 1, compute dL/dW1]
    end
    H --> I[Gradient descent: update W1, W2, b1, b2]
```

### The Vanishing and Exploding Gradient Problems

**Key Points**

- In deep networks, the chain rule causes gradients to be computed as a product of many terms across layers; if these terms are consistently small (e.g., due to saturating activations like sigmoid/tanh whose derivatives are bounded well below 1), the gradient can shrink exponentially as it propagates backward — the **vanishing gradient problem** — causing early layers to learn extremely slowly or not at all.
- Conversely, if the terms are consistently large, gradients can grow exponentially — the **exploding gradient problem** — causing unstable, erratic weight updates and numerical overflow.
- Standard mitigations include: using ReLU-family activations (which do not saturate for positive inputs), careful weight initialization schemes (Xavier/Glorot, He initialization) designed to keep gradient magnitudes stable across layers, batch normalization, gradient clipping (capping gradient magnitude to prevent explosion), and architectures specifically designed to preserve gradient flow (residual/skip connections, LSTM/GRU gating mechanisms for recurrent networks).
- This problem is particularly relevant for recurrent architectures applied to long sensor sequences in PdM (e.g., predicting RUL from a long history of readings), which is a primary motivation behind the LSTM and GRU architectures' internal gating mechanisms.

### Optimizer Variants Beyond Vanilla Gradient Descent

| Optimizer | Key Mechanism | Practical Benefit |
| --- | --- | --- |
| SGD with Momentum | Accumulates a moving average of past gradients | Smooths noisy updates, accelerates convergence along consistent directions |
| RMSProp | Adapts the learning rate per-parameter based on recent squared gradient magnitude | Handles differently scaled gradients across parameters |
| Adam | Combines momentum and per-parameter adaptive learning rates | Widely used default; generally robust across many architectures with minimal tuning |
| AdamW | Adam with decoupled weight decay | Improves regularization behavior compared to standard Adam with L2 penalty |

**Key Points**

- **Momentum** helps the optimizer maintain velocity through shallow regions or noisy gradient directions and can help escape certain types of poor local minima or saddle points, though it introduces its own hyperparameter (the momentum coefficient) to tune.
- **Adam** (Adaptive Moment Estimation) is the most commonly used default optimizer in modern deep learning practice due to its generally robust performance across a wide range of architectures and problems with relatively little hyperparameter tuning required, though it is not universally superior to well-tuned SGD with momentum on every task. [Inference: whether Adam or tuned SGD-with-momentum yields better final generalization performance is architecture- and dataset-dependent, and is a topic of ongoing empirical comparison rather than settled consensus.]

**Example**

```python
import torch
import torch.nn as nn
import torch.optim as optim

model = nn.Sequential(
    nn.Linear(10, 64), nn.ReLU(),
    nn.Linear(64, 32), nn.ReLU(),
    nn.Linear(32, 1)
)

criterion = nn.MSELoss()

# Adam optimizer: adaptive per-parameter learning rates + momentum
optimizer = optim.Adam(model.parameters(), lr=1e-3)

# Learning rate scheduler: reduce LR when validation loss plateaus
scheduler = optim.lr_scheduler.ReduceLROnPlateau(optimizer, mode='min', factor=0.5, patience=5)

# Conceptual training loop illustrating the forward/backward/step cycle
# for epoch in range(n_epochs):
#     optimizer.zero_grad()               # clear accumulated gradients
#     predictions = model(X_batch)         # forward pass
#     loss = criterion(predictions, y_batch)
#     loss.backward()                      # backward pass: backpropagation computes gradients
#
#     torch.nn.utils.clip_grad_norm_(model.parameters(), max_norm=1.0)  # exploding-gradient mitigation
#
#     optimizer.step()                     # gradient descent: update parameters
#     scheduler.step(val_loss)             # adjust learning rate based on validation performance
```

### Convergence Diagnostics

**Key Points**

- Monitoring the training loss curve across epochs is the primary diagnostic for gradient descent behavior: a smoothly decreasing curve indicates healthy convergence, while a plateauing curve may indicate too small a learning rate or a genuine local minimum/saddle point, and an erratic, spiking curve typically indicates too large a learning rate or an exploding gradient issue.
- Comparing training loss against validation loss across epochs (as in the bias-variance and learning-curve diagnostics) reveals whether continued training is improving genuine generalization or merely fitting training-set noise — informing early stopping decisions.
- Gradient norm monitoring (tracking the overall magnitude of gradients during training) can directly diagnose vanishing or exploding gradient issues before they visibly manifest as training instability.

### Common Pitfalls

- Selecting a learning rate that is far too large or far too small without a systematic search (e.g., a learning rate range test), leading to divergence or impractically slow training respectively.
- Using sigmoid or tanh activations throughout a deep network without any mitigation, making the vanishing gradient problem substantially more likely as network depth increases.
- Neglecting gradient clipping when training recurrent architectures (LSTM/GRU) on long sensor sequences, risking exploding gradients and unstable training.
- Assuming a decreasing training loss alone indicates a well-trained, generalizable model, without also monitoring validation loss to check for overfitting during the same training run.

**Next Steps**

- Perceptrons and Multilayer Networks
- Recurrent Neural Networks (LSTM/GRU) for Sequential Sensor Data
- Weight Initialization Strategies (Xavier/Glorot, He Initialization)
- Batch Normalization and Training Stabilization Techniques
- Regularization Techniques
- Hyperparameter Tuning: Grid Search, Random Search, and Bayesian Optimization
- Convolutional Neural Networks for Spectrogram and Vibration Analysis