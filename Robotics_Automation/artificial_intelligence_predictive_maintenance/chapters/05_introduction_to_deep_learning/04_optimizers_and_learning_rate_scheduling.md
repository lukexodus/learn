## Optimizers and Learning Rate Scheduling

### Overview

Optimizers are the algorithms that translate computed gradients into actual parameter updates during neural network training, and learning rate scheduling governs how the step size of those updates changes over the course of training. While backpropagation determines *what* the gradient is, the optimizer determines *how* that gradient is used to update weights — and this choice materially affects training speed, stability, and final model quality. For predictive maintenance deep learning models, which are often trained on comparatively limited labeled datasets, optimizer and schedule choice can meaningfully affect whether training converges to a good solution at all within a practical number of epochs.

### Key Points

- All modern optimizers build on the basic gradient descent update $\theta \leftarrow \theta - \eta\nabla_\theta L$, but differ in how they compute the effective step direction and magnitude.
- **Momentum-based** optimizers accumulate a running average of past gradients to smooth noisy updates and accelerate convergence.
- **Adaptive learning rate** optimizers (RMSProp, Adam) scale the learning rate per-parameter based on historical gradient magnitudes.
- **Learning rate schedules** adjust the global learning rate over training epochs/steps, independent of the optimizer's own internal adaptivity, and are typically combined with an adaptive optimizer rather than used as an alternative to one.

### SGD with Momentum

**Key Points**

- Vanilla SGD's per-step direction depends only on the current mini-batch gradient, which can be noisy and cause the optimization path to oscillate, particularly in loss landscapes with steep curvature in one direction and shallow curvature in another.
- Momentum accumulates an exponentially decaying moving average of past gradients, and uses this accumulated "velocity" term for the parameter update rather than the raw current gradient:

$$v_t = \beta v_{t-1} + (1-\beta)\nabla_\theta L, \qquad \theta \leftarrow \theta - \eta v_t$$

- This smooths out noisy oscillations and allows the optimizer to build up speed in directions of consistent gradient, often accelerating convergence, particularly through shallow, elongated regions of the loss surface ("ravines").
- The momentum coefficient $\beta$ (typically 0.9) controls how much past gradient history is retained; higher values produce smoother but potentially slower-to-adjust trajectories.

### Adaptive Learning Rate Optimizers

**Key Points**

- **AdaGrad** scales each parameter's learning rate inversely proportional to the square root of the cumulative sum of its squared past gradients, giving infrequently updated parameters (e.g., those associated with rarely activated features) larger effective updates.
- AdaGrad's cumulative sum grows monotonically throughout training, which causes the effective learning rate to shrink continuously and can cause training to stall prematurely — the motivation behind **RMSProp**.
- **RMSProp** replaces AdaGrad's cumulative sum with an exponentially decaying moving average of squared gradients, preventing the unbounded shrinkage of the effective learning rate while retaining the benefit of per-parameter adaptivity:

$$s_t = \rho s_{t-1} + (1-\rho)(\nabla_\theta L)^2, \qquad \theta \leftarrow \theta - \frac{\eta}{\sqrt{s_t}+\epsilon}\nabla_\theta L$$

### Adam: Combining Momentum and Adaptivity

**Key Points**

- **Adam (Adaptive Moment Estimation)** combines momentum (a moving average of the gradient itself, the "first moment") with RMSProp-style adaptive scaling (a moving average of the squared gradient, the "second moment"):

$$m_t = \beta_1 m_{t-1} + (1-\beta_1)\nabla_\theta L, \qquad v_t = \beta_2 v_{t-1} + (1-\beta_2)(\nabla_\theta L)^2$$



$$\theta \leftarrow \theta - \eta \frac{\hat{m}_t}{\sqrt{\hat{v}_t}+\epsilon}$$

where $\hat{m}_t, \hat{v}_t$ are bias-corrected estimates that compensate for the moving averages being initialized at zero.

- Adam is the most widely used default optimizer in modern deep learning practice, generally offering fast, robust convergence across a wide variety of architectures with comparatively little hyperparameter tuning required beyond the base learning rate.
- **AdamW** modifies Adam by decoupling weight decay from the gradient-based update rather than folding it into the gradient itself (as standard L2 regularization does), which has been shown to improve regularization behavior in many settings compared to plain Adam with an L2 penalty added to the loss.

### Optimizer Comparison

| Optimizer | Momentum | Per-Parameter Adaptivity | Typical Use Case |
| --- | --- | --- | --- |
| SGD (vanilla) | No | No | Simple baselines, well-understood convergence theory |
| SGD + Momentum | Yes | No | Convolutional networks, when careful LR scheduling is used |
| RMSProp | No (implicit smoothing only) | Yes | Recurrent networks, non-stationary objectives |
| Adam | Yes | Yes | General-purpose default across most architectures |
| AdamW | Yes | Yes | Adam-based training with well-behaved weight decay/regularization |

**Example**

```python
import torch
import torch.nn as nn
import torch.optim as optim

model = nn.Sequential(
    nn.Linear(20, 128), nn.ReLU(),
    nn.Linear(128, 64), nn.ReLU(),
    nn.Linear(64, 1)
)

# Adam: momentum (beta1) + adaptive scaling (beta2), standard default hyperparameters
optimizer_adam = optim.Adam(model.parameters(), lr=1e-3, betas=(0.9, 0.999), eps=1e-8)

# SGD with momentum, an alternative often paired with careful LR scheduling
optimizer_sgd = optim.SGD(model.parameters(), lr=1e-2, momentum=0.9, nesterov=True)

# AdamW: Adam with decoupled weight decay for improved regularization behavior
optimizer_adamw = optim.AdamW(model.parameters(), lr=1e-3, weight_decay=1e-4)
```

### Learning Rate Scheduling Strategies

**Key Points**

- A learning rate schedule adjusts $\eta$ over the course of training, independent of (and typically layered on top of) the optimizer's own internal adaptivity mechanisms.
- **Step decay**: reduces the learning rate by a fixed factor at predetermined epochs (e.g., halve every 20 epochs) — simple but requires the schedule to be specified in advance without regard to actual training dynamics.
- **Exponential decay**: continuously reduces the learning rate by a fixed multiplicative factor each epoch, providing a smoother decay profile than discrete step decay.
- **Cosine annealing**: decreases the learning rate following a cosine curve from an initial value down to near zero over a specified number of epochs, and is widely used in modern training recipes due to its smooth, gradual reduction profile.
- **ReduceLROnPlateau**: reduces the learning rate only when a monitored metric (typically validation loss) stops improving for a specified number of epochs — an adaptive, data-driven schedule rather than one fixed in advance.
- **Warmup**: gradually increases the learning rate from a small initial value up to the target rate over the first several epochs/steps, which can stabilize early training, particularly for larger models or when using large batch sizes.

### Scheduling Strategy Selection

```mermaid
flowchart TD
    A[Select learning rate schedule] --> B{Training dynamics known in advance?}
    B -->|Yes, fixed budget of epochs| C[Cosine annealing or step decay]
    B -->|No, want adaptive response| D[ReduceLROnPlateau based on validation loss]
    C --> E{Large model or large batch size?}
    D --> E
    E -->|Yes| F[Add warmup phase at start of training]
    E -->|No| G[Proceed without warmup]
    F --> H[Monitor training/validation loss curves]
    G --> H
    H --> I{Loss unstable or diverging?}
    I -->|Yes| J[Reduce base learning rate, add gradient clipping]
    I -->|No| K[Continue training to convergence]
```

**Example**

```python
import torch.optim as optim

optimizer = optim.Adam(model.parameters(), lr=1e-3)

# Cosine annealing schedule over 50 epochs
scheduler_cosine = optim.lr_scheduler.CosineAnnealingLR(optimizer, T_max=50, eta_min=1e-6)

# Adaptive schedule: reduce LR by half if validation loss plateaus for 5 epochs
scheduler_plateau = optim.lr_scheduler.ReduceLROnPlateau(
    optimizer, mode='min', factor=0.5, patience=5, min_lr=1e-6
)

# Conceptual training loop showing scheduler integration
# for epoch in range(n_epochs):
#     train_one_epoch(model, optimizer, train_loader)
#     val_loss = evaluate(model, val_loader)
#     scheduler_plateau.step(val_loss)   # for ReduceLROnPlateau, pass the monitored metric
#     # scheduler_cosine.step()          # for epoch-based schedules, call after each epoch
```

### Choosing an Optimizer and Schedule for PdM Models

**Key Points**

- Adam (or AdamW) combined with either cosine annealing or ReduceLROnPlateau is a strong, broadly applicable default for most PdM deep learning tasks (fault classification, RUL regression), requiring comparatively little manual tuning to get reasonable results.
- SGD with momentum, combined with a carefully tuned step-decay or cosine schedule, can in some cases achieve better final generalization performance than Adam, particularly for convolutional architectures, but typically requires more careful tuning of the initial learning rate and schedule to realize this benefit. [Inference: whether this generalization advantage materializes for a specific PdM dataset and architecture is not predictable in advance and requires empirical comparison.]
- Given the frequently modest size of labeled PdM datasets, favoring an optimizer/schedule combination that converges reliably with minimal tuning (Adam + ReduceLROnPlateau) is often a pragmatic starting point before investing in more extensive optimizer/schedule tuning.

### Common Pitfalls

- Using a fixed, untuned learning rate throughout training without any schedule, leaving potential convergence speed and final performance on the table.
- Setting an initial learning rate far too high when using a schedule with a long decay horizon (e.g., cosine annealing over many epochs), causing instability in early training before the schedule has meaningfully reduced the rate.
- Applying `ReduceLROnPlateau` while monitoring training loss rather than validation loss, which can mask overfitting and reduce the learning rate for the wrong reason.
- Switching optimizers mid-project (e.g., from Adam to SGD) without also re-tuning the learning rate and schedule, since the two optimizer families generally require substantially different learning rate magnitudes to perform comparably.

**Next Steps**

- Backpropagation and Gradient Descent
- Regularization Techniques
- Hyperparameter Tuning: Grid Search, Random Search, and Bayesian Optimization
- Batch Normalization and Training Stabilization Techniques
- Weight Initialization Strategies (Xavier/Glorot, He Initialization)
- Recurrent Neural Networks (LSTM/GRU) for Sequential Sensor Data
- Convolutional Neural Networks for Spectrogram and Vibration Analysis