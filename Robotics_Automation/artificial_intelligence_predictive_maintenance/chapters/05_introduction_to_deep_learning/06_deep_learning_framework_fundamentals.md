## Deep Learning Framework Fundamentals


### Overview

Deep learning frameworks provide the software infrastructure — automatic differentiation, GPU-accelerated tensor operations, pre-built layers, and training utilities — that make building and training neural networks practical without manually implementing backpropagation or low-level numerical operations. For predictive maintenance practitioners, fluency with at least one major framework (PyTorch or TensorFlow/Keras being the dominant choices) is the practical prerequisite for implementing any of the neural architectures (MLPs, CNNs, LSTMs) used elsewhere in a PdM deep learning pipeline.

### Key Points

- All modern frameworks are built around the **tensor** as the core data structure — a multi-dimensional array analogous to a NumPy array, but with support for GPU acceleration and automatic gradient tracking.
- **Automatic differentiation (autodiff)** is the core mechanism that eliminates the need to manually derive and implement backpropagation gradients for custom architectures.
- The two dominant frameworks, **PyTorch** and **TensorFlow** (typically used via its high-level **Keras** API), differ primarily in programming style (imperative/dynamic vs. historically more static graph-based) rather than in fundamental capability.
- GPU acceleration is essential for training deep learning models on realistically sized PdM datasets in practical time, since neural network training involves large numbers of matrix operations that parallelize efficiently on GPU hardware.

### Tensors: The Core Data Structure

**Key Points**

- A tensor generalizes the concept of scalars (0-D), vectors (1-D), and matrices (2-D) to arbitrary numbers of dimensions — a batch of multivariate sensor time-series, for example, might be represented as a 3-D tensor with dimensions (batch_size, time_steps, n_sensors).
- Tensors support the same core operations as NumPy arrays (indexing, slicing, broadcasting, matrix multiplication) but are additionally able to reside on GPU memory and to track the computational operations applied to them for later gradient computation.
- Moving data between CPU and GPU memory is an explicit operation in most frameworks (e.g., PyTorch's `.to(device)`), and is a common source of runtime errors when tensors on different devices are inadvertently combined in an operation.

**Example**

```python
import torch

# Tensor creation and basic operations
sensor_batch = torch.randn(32, 100, 5)  # (batch_size=32, time_steps=100, n_sensors=5)
print(f"Shape: {sensor_batch.shape}, dtype: {sensor_batch.dtype}")

# Move to GPU if available
device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
sensor_batch = sensor_batch.to(device)

# Autodiff: tensors requiring gradients track their computation history
weights = torch.randn(5, 1, requires_grad=True, device=device)
output = sensor_batch @ weights  # matrix multiplication; broadcasts across time_steps
loss = output.mean()
loss.backward()  # automatic differentiation computes d(loss)/d(weights)
print(f"Gradient shape: {weights.grad.shape}")
```

### Automatic Differentiation

**Key Points**

- Autodiff frameworks construct a **computational graph** during the forward pass, recording every differentiable operation applied to tensors with gradient tracking enabled.
- During the backward pass, the framework automatically applies the chain rule through this recorded graph to compute gradients with respect to every tracked tensor, eliminating the need for manual gradient derivation even for highly complex, custom architectures.
- **PyTorch** uses a **dynamic computational graph** (define-by-run): the graph is constructed fresh on each forward pass, allowing natural use of Python control flow (loops, conditionals) within model definitions.
- **TensorFlow** historically used a **static computational graph** (define-then-run), requiring the graph to be fully specified before execution; TensorFlow 2.x's eager execution mode (the current default) adopts a dynamic, PyTorch-like style while retaining the option to compile static graphs (via `tf.function`) for performance.

### PyTorch vs. TensorFlow/Keras — Comparison

| Property | PyTorch | TensorFlow / Keras |
| --- | --- | --- |
| Programming style | Dynamic graph (define-by-run), imperative | Eager by default; `tf.function` compiles static graphs |
| API level | Lower-level, explicit control common | Keras provides a high-level, more declarative API |
| Debugging | Standard Python debugging tools work naturally | Slightly more indirect when using compiled `tf.function` graphs |
| Common adoption context | Research, custom architectures, rapid prototyping | Production deployment pipelines, TensorFlow Serving/TFLite ecosystem |
| Deployment tooling | TorchServe, ONNX export | TensorFlow Serving, TensorFlow Lite (edge deployment), TensorFlow.js |

**Key Points**

- Both frameworks are functionally comparable for the vast majority of PdM modeling tasks; the choice is often driven by team familiarity, existing codebase, or specific deployment target requirements rather than a fundamental capability gap. [Inference: any specific performance difference between the two frameworks for a given architecture is implementation- and version-dependent, and general claims of one being definitively "faster" are not reliable without benchmarking the specific case.]
- TensorFlow's mature edge-deployment tooling (TensorFlow Lite) is a particularly relevant consideration for PdM use cases involving inference on resource-constrained edge devices (e.g., an embedded sensor gateway performing on-device anomaly scoring).

### Core Building Blocks: Layers, Models, and Training Loops

**Key Points**

- Both frameworks provide pre-built layer implementations (`nn.Linear`, `nn.Conv1d`, `nn.LSTM` in PyTorch; `Dense`, `Conv1D`, `LSTM` in Keras) that encapsulate learnable parameters and their forward computation, avoiding the need to implement standard layer types from scratch.
- Models are typically defined either by composing pre-built layers sequentially (PyTorch's `nn.Sequential`, Keras' `Sequential` API) for simple architectures, or by subclassing a base model class and defining a custom `forward`/`call` method for architectures requiring non-linear data flow (e.g., skip connections, multiple inputs/outputs).
- PyTorch requires the training loop (iterating over epochs and batches, computing loss, calling `backward()`, and stepping the optimizer) to be written explicitly by the user, offering fine-grained control; Keras provides a high-level `model.fit()` method that encapsulates this loop, trading some flexibility for convenience and reduced boilerplate.

**Example**

```python
# PyTorch: explicit training loop
import torch.nn as nn
import torch.optim as optim

class SimpleMLP(nn.Module):
    def __init__(self, n_features, n_classes):
        super().__init__()
        self.net = nn.Sequential(
            nn.Linear(n_features, 64), nn.ReLU(),
            nn.Linear(64, n_classes)
        )
    def forward(self, x):
        return self.net(x)

model = SimpleMLP(n_features=10, n_classes=3)
optimizer = optim.Adam(model.parameters(), lr=1e-3)
criterion = nn.CrossEntropyLoss()

# for epoch in range(n_epochs):
#     for X_batch, y_batch in train_loader:
#         optimizer.zero_grad()
#         loss = criterion(model(X_batch), y_batch)
#         loss.backward()
#         optimizer.step()
```

```python
# Keras: high-level training API
from tensorflow import keras
from tensorflow.keras import layers

model = keras.Sequential([
    layers.Dense(64, activation='relu', input_shape=(10,)),
    layers.Dense(3, activation='softmax')
])

model.compile(optimizer='adam', loss='sparse_categorical_crossentropy', metrics=['accuracy'])
# model.fit(X_train, y_train, validation_data=(X_val, y_val), epochs=50, batch_size=32)
```

### Data Loading and Pipelines

**Key Points**

- PyTorch's `Dataset` and `DataLoader` classes provide a standard interface for batching, shuffling, and (optionally) parallel data loading, particularly important for large sensor datasets that may not fit entirely in memory.
- TensorFlow's `tf.data.Dataset` API provides analogous functionality, with a strong emphasis on building efficient, potentially parallelized input pipelines that can overlap data loading with model computation.
- For PdM specifically, custom `Dataset`/`tf.data` pipeline logic is often needed to implement domain-specific windowing (extracting fixed-length sequences from longer sensor streams), asset-aware batching (ensuring group-aware train/validation splits are respected at the data-loading level), and on-the-fly feature computation.

### Deep Learning Development Workflow

```mermaid
flowchart TD
    A[Raw sensor data] --> B[Build data pipeline: Dataset/DataLoader or tf.data]
    B --> C[Define model architecture: layers + forward/call method]
    C --> D[Select loss function and optimizer]
    D --> E[Training loop: forward pass, compute loss, backward pass, optimizer step]
    E --> F[Validate on held-out data each epoch]
    F --> G{Performance satisfactory?}
    G -->|No| H[Adjust architecture, regularization, or hyperparameters]
    H --> C
    G -->|Yes| I[Export/serialize model for deployment]
    I --> J[Deploy: TorchServe, ONNX, TensorFlow Serving/Lite]
```

### GPU Acceleration Considerations

**Key Points**

- Training deep learning models on CPU alone is feasible for small models and datasets but becomes impractically slow for larger architectures (deep CNNs, large LSTMs) or large PdM datasets — GPU acceleration exploits the highly parallel nature of the matrix operations that dominate neural network computation.
- Explicit device management (ensuring model parameters, input tensors, and computed intermediate values all reside on the same device — CPU or a specific GPU) is a common source of runtime errors for practitioners new to a framework.
- Mixed-precision training (using lower-precision floating point representations for parts of the computation) can substantially reduce memory usage and increase training speed on compatible GPU hardware, at a typically small and often negligible cost to final model accuracy. [Inference: whether mixed-precision training measurably affects final model accuracy for a specific PdM task depends on the model and data characteristics and should be validated empirically rather than assumed negligible.]

### Common Pitfalls

- Forgetting to move both model and input data to the same device (CPU/GPU), producing a device-mismatch runtime error.
- Leaving a model in training mode (with dropout and batch normalization behaving accordingly) during validation/inference, or vice versa, producing incorrect and non-reproducible outputs.
- Building an inefficient data loading pipeline that becomes the primary training bottleneck, leaving expensive GPU compute underutilized while waiting for the next batch of preprocessed sensor data.
- Choosing a framework based on incomplete familiarity with its deployment ecosystem, only discovering deployment-target limitations (e.g., edge-device constraints) after substantial modeling work has already been completed in a framework that is not well suited to the eventual deployment target.

**Next Steps**

- Perceptrons and Multilayer Networks
- Convolutional Neural Networks for Spectrogram and Vibration Analysis
- Recurrent Neural Networks (LSTM/GRU) for Sequential Sensor Data
- Model Deployment and Edge Inference for Predictive Maintenance
- GPU Acceleration and Mixed-Precision Training
- Data Pipeline Design for Large-Scale Sensor Datasets
- Model Serialization and Versioning for Production ML Systems