## PyTorch for Research and Production Models


### Overview

PyTorch is an open-source deep learning framework developed by Meta AI, built around dynamic computation graphs (define-by-run execution) and a tensor library with GPU acceleration. It is widely favored in research settings for its imperative, Python-native programming model, and has matured into a production-ready framework through TorchScript, `torch.compile`, and TorchServe. In predictive maintenance contexts, PyTorch is commonly used for building custom sequence models, graph neural networks for sensor-network topologies, and research-stage anomaly detection architectures that require non-standard training loops.

### PyTorch vs. TensorFlow/Keras: Positioning

**Key Points**

- PyTorch uses eager execution by default, meaning operations run immediately and the graph is built dynamically at runtime, which simplifies debugging with standard Python tools
- TensorFlow historically used static graphs; both frameworks have converged significantly, with PyTorch offering `torch.compile` for graph optimization and TensorFlow offering eager mode by default since version 2.x
- PyTorch's flexibility makes it a common choice for research code involving custom loss functions, novel architectures, or non-standard training loops in predictive maintenance R&D, while both frameworks are viable for production deployment

### Core Architecture

```mermaid
flowchart TD
    A[Raw Sensor Data] --> B[Dataset and DataLoader]
    B --> C[nn.Module Model Definition]
    C --> D[Custom Training Loop with Autograd]
    D --> E[Trained Model - state_dict or TorchScript]
    E --> F[TorchServe - Production Inference API]
    E --> G[ONNX Export - Cross-Platform Deployment]
    E --> H[torch.compile - Optimized Execution]
```

### Installation

```bash
# CPU-only
pip install torch torchvision torchaudio

# GPU (CUDA-enabled), version-specific index URL
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121

# Verify GPU availability
python -c "import torch; print(torch.cuda.is_available())"
```

[Unverified] The correct CUDA index URL depends on installed CUDA toolkit version and the PyTorch release; consult the official PyTorch installation selector for the exact combination before provisioning training infrastructure.

### Core Building Blocks

- **`torch.Tensor`** — n-dimensional array with automatic differentiation support via `requires_grad`
- **`torch.autograd`** — reverse-mode automatic differentiation engine that records operations on tensors to compute gradients
- **`torch.nn.Module`** — base class for all neural network layers and models, requiring a `forward()` method
- **`torch.optim`** — optimization algorithms (SGD, Adam, AdamW, etc.)
- **`torch.utils.data.Dataset` / `DataLoader`** — data loading and batching abstractions

### Data Pipeline for Sensor Time-Series

```python
import torch
from torch.utils.data import Dataset, DataLoader
import numpy as np

class SensorWindowDataset(Dataset):
    def __init__(self, sensor_array, labels, window_size=50):
        self.sensor_array = sensor_array
        self.labels = labels
        self.window_size = window_size

    def __len__(self):
        return len(self.sensor_array) - self.window_size

    def __getitem__(self, idx):
        window = self.sensor_array[idx: idx + self.window_size]
        label = self.labels[idx + self.window_size]
        return torch.tensor(window, dtype=torch.float32), torch.tensor(label, dtype=torch.float32)

train_dataset = SensorWindowDataset(train_sensor_array, train_labels, window_size=50)
train_loader = DataLoader(train_dataset, batch_size=32, shuffle=True, num_workers=4)
```

`num_workers` spawns subprocesses for parallel data loading, which generally reduces I/O bottlenecks; the optimal value depends on CPU core count and dataset I/O characteristics.

### Building a Predictive Maintenance Model (Custom `nn.Module`)

```python
import torch.nn as nn

class RULPredictor(nn.Module):
    def __init__(self, num_features, hidden_size=64):
        super().__init__()
        self.conv1d = nn.Conv1d(in_channels=num_features, out_channels=64, kernel_size=3)
        self.relu = nn.ReLU()
        self.pool = nn.MaxPool1d(kernel_size=2)
        self.lstm = nn.LSTM(input_size=64, hidden_size=hidden_size, num_layers=2, batch_first=True)
        self.fc1 = nn.Linear(hidden_size, 32)
        self.dropout = nn.Dropout(0.3)
        self.fc2 = nn.Linear(32, 1)

    def forward(self, x):
        # x shape: (batch, seq_len, num_features) -> permute for Conv1d
        x = x.permute(0, 2, 1)
        x = self.relu(self.conv1d(x))
        x = self.pool(x)
        x = x.permute(0, 2, 1)
        lstm_out, (h_n, c_n) = self.lstm(x)
        x = self.fc1(lstm_out[:, -1, :])
        x = self.dropout(x)
        return self.fc2(x)

model = RULPredictor(num_features=14)
```

### Custom Training Loop

Unlike Keras's `model.fit()`, PyTorch requires an explicit training loop, which is the primary reason it is favored for research requiring fine-grained control:

```python
import torch.optim as optim

device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
model.to(device)

optimizer = optim.Adam(model.parameters(), lr=1e-3)
loss_fn = nn.MSELoss()

def train_one_epoch(model, loader, optimizer, loss_fn, device):
    model.train()
    total_loss = 0.0
    for x_batch, y_batch in loader:
        x_batch, y_batch = x_batch.to(device), y_batch.to(device)

        optimizer.zero_grad()
        predictions = model(x_batch).squeeze()
        loss = loss_fn(predictions, y_batch)
        loss.backward()
        optimizer.step()

        total_loss += loss.item() * x_batch.size(0)
    return total_loss / len(loader.dataset)

for epoch in range(100):
    train_loss = train_one_epoch(model, train_loader, optimizer, loss_fn, device)
    print(f"Epoch {epoch+1}: Train Loss = {train_loss:.4f}")
```

`optimizer.zero_grad()` clears accumulated gradients from the previous step; PyTorch accumulates gradients by default across `backward()` calls unless explicitly cleared, which is a common source of bugs for newcomers to the framework.

### Validation Loop and Early Stopping

```python
def validate(model, loader, loss_fn, device):
    model.eval()
    total_loss = 0.0
    with torch.no_grad():
        for x_batch, y_batch in loader:
            x_batch, y_batch = x_batch.to(device), y_batch.to(device)
            predictions = model(x_batch).squeeze()
            loss = loss_fn(predictions, y_batch)
            total_loss += loss.item() * x_batch.size(0)
    return total_loss / len(loader.dataset)

best_val_loss = float("inf")
patience, patience_counter = 10, 0

for epoch in range(100):
    train_loss = train_one_epoch(model, train_loader, optimizer, loss_fn, device)
    val_loss = validate(model, val_loader, loss_fn, device)

    if val_loss < best_val_loss:
        best_val_loss = val_loss
        patience_counter = 0
        torch.save(model.state_dict(), "best_rul_model.pt")
    else:
        patience_counter += 1
        if patience_counter >= patience:
            print("Early stopping triggered")
            break
```

`model.eval()` disables dropout and switches batch normalization to use running statistics rather than batch statistics; `torch.no_grad()` disables gradient tracking to reduce memory usage during inference.

### Classification Variant: Failure Mode Detection

```python
class FailureClassifier(nn.Module):
    def __init__(self, num_features, num_classes, hidden_size=64):
        super().__init__()
        self.lstm = nn.LSTM(num_features, hidden_size, batch_first=True)
        self.fc = nn.Linear(hidden_size, num_classes)

    def forward(self, x):
        lstm_out, _ = self.lstm(x)
        return self.fc(lstm_out[:, -1, :])

model = FailureClassifier(num_features=14, num_classes=5)
loss_fn = nn.CrossEntropyLoss(weight=class_weights_tensor)  # handles class imbalance
```

`nn.CrossEntropyLoss` combines log-softmax and negative log-likelihood loss internally, so raw logits (not softmax probabilities) should be passed directly to it.

### Graph Neural Networks for Sensor Network Topologies

Industrial equipment often has sensors with known physical/topological relationships (e.g., pipeline segments, rotating shaft assemblies). PyTorch Geometric (PyG), an extension library built on PyTorch, supports graph-structured modeling:

```python
# Requires: pip install torch_geometric
from torch_geometric.nn import GCNConv
import torch.nn.functional as F

class SensorGCN(nn.Module):
    def __init__(self, num_features, hidden_channels, num_classes):
        super().__init__()
        self.conv1 = GCNConv(num_features, hidden_channels)
        self.conv2 = GCNConv(hidden_channels, num_classes)

    def forward(self, x, edge_index):
        x = self.conv1(x, edge_index)
        x = F.relu(x)
        x = self.conv2(x, edge_index)
        return x
```

This architecture propagates information along a graph defined by `edge_index` (sensor adjacency), which [Inference] can capture spatial correlations between physically connected components better than architectures that treat each sensor channel independently, though this depends on whether the physical topology is genuinely informative for the failure modes being modeled.

### Moving from Research to Production

```mermaid
flowchart LR
    A[Research Model - nn.Module] --> B{Production Path}
    B --> C[TorchScript - torch.jit.trace or script]
    B --> D[ONNX Export - Cross-Framework Interop]
    C --> E[TorchServe Deployment]
    D --> F[ONNX Runtime - Optimized Inference]
    D --> G[TensorRT - NVIDIA GPU Acceleration]
```

**TorchScript conversion:**

```python
model.eval()
example_input = torch.randn(1, 50, 14)
traced_model = torch.jit.trace(model, example_input)
traced_model.save("rul_model_traced.pt")
```

`torch.jit.trace` records operations executed on the example input and freezes them into a static graph; this approach does not correctly capture data-dependent control flow (e.g., `if` statements branching on tensor values), for which `torch.jit.script` should be used instead.

**ONNX export for cross-platform deployment:**

```python
torch.onnx.export(
    model,
    example_input,
    "rul_model.onnx",
    input_names=["sensor_window"],
    output_names=["rul_estimate"],
    dynamic_axes={"sensor_window": {0: "batch_size"}}
)
```

**Serving with TorchServe:**

```bash
torch-model-archiver --model-name rul_predictor \
    --version 1.0 \
    --serialized-file rul_model_traced.pt \
    --handler custom_handler.py \
    --export-path model_store

torchserve --start --model-store model_store --models rul_predictor=rul_predictor.mar
```

### Performance Optimization

- **`torch.compile`** (introduced in PyTorch 2.0) — just-in-time compiles the model into optimized kernels, generally improving throughput with minimal code changes:

```python
model = torch.compile(model)
```

- **Automatic Mixed Precision (AMP)** — uses lower-precision (FP16/BF16) computation for eligible operations to reduce memory usage and increase throughput on compatible GPUs:

```python
scaler = torch.cuda.amp.GradScaler()

with torch.cuda.amp.autocast():
    predictions = model(x_batch)
    loss = loss_fn(predictions, y_batch)

scaler.scale(loss).backward()
scaler.step(optimizer)
scaler.update()
```

[Unverified] Actual speedup from `torch.compile` and AMP varies substantially by model architecture, batch size, and GPU generation; benchmarking on the target hardware is recommended before assuming specific performance gains.

### Distributed Training

For large-scale sensor fleets requiring training across multiple GPUs or nodes:

```python
# DistributedDataParallel (DDP) - recommended over deprecated DataParallel
import torch.distributed as dist
from torch.nn.parallel import DistributedDataParallel as DDP

dist.init_process_group(backend="nccl")
model = DDP(model, device_ids=[local_rank])
```

### Model Evaluation Considerations

**Key Points**

- Use precision, recall, F1, and confusion matrices for failure classification rather than raw accuracy, given the typical rarity of failure events in maintenance datasets
- For RUL regression, report RMSE and a custom asymmetric scoring function penalizing late predictions more than early ones
- Split validation sets by physical asset/unit ID rather than randomly by timestamp, to avoid a model implicitly memorizing per-unit degradation signatures instead of learning generalizable degradation patterns

### Common Pitfalls

- **Forgetting `optimizer.zero_grad()`**: gradients accumulate silently across batches, producing incorrect updates
- **Leaving `model.train()` mode active during inference**: dropout and batch norm behave differently in train vs. eval mode, producing inconsistent predictions if `model.eval()` is not called
- **Device mismatch errors**: tensors and model must reside on the same device (CPU or GPU); mixing them raises a runtime error
- **Improper handling of variable-length sequences**: sensor logs of differing lengths require padding and `pack_padded_sequence` for correct LSTM/GRU behavior

### Example: Minimal End-to-End Snippet

```python
import torch, torch.nn as nn, torch.optim as optim

device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

model = RULPredictor(num_features=14).to(device)
optimizer = optim.Adam(model.parameters(), lr=1e-3)
loss_fn = nn.MSELoss()

for epoch in range(20):
    model.train()
    for x_batch, y_batch in train_loader:
        x_batch, y_batch = x_batch.to(device), y_batch.to(device)
        optimizer.zero_grad()
        loss = loss_fn(model(x_batch).squeeze(), y_batch)
        loss.backward()
        optimizer.step()

torch.save(model.state_dict(), "pdm_model.pt")
```

**Next Steps**

- PyTorch Lightning for reducing training-loop boilerplate while retaining flexibility
- PyTorch Geometric for graph-based sensor network modeling
- Autoencoders and Variational Autoencoders in PyTorch for unsupervised anomaly detection
- ONNX Runtime and TensorRT for optimized production inference
- Distributed training strategies (DDP, FSDP) for large-scale fleet models
- Hyperparameter optimization with Optuna or Ray Tune
- Comparing PyTorch and TensorFlow/Keras workflows for team standardization decisions
- MLOps integration (MLflow, Weights & Biases) for experiment tracking