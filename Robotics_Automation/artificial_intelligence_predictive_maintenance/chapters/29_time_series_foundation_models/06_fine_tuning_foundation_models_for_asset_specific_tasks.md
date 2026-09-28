## Fine Tuning Foundation Models for Asset Specific Tasks

### Overview

Fine-tuning adapts a pretrained time series foundation model — such as those covered under Overview of the Chronos TimesFM Moirai and Lag Llama Model Families — to a specific asset, asset class, or predictive maintenance task by updating some or all of its parameters using target-domain historical data. While zero-shot and lightweight few-shot adaptation were introduced under Zero Shot and Few Shot Forecasting with Pretrained Transformers, this topic focuses specifically on the full fine-tuning workflow: when it is warranted, how it is implemented in practice, and the specific considerations relevant to adapting general-purpose foundation models to the specialized characteristics of industrial asset data.

### When Fine-Tuning Is Warranted

Fine-tuning requires a meaningfully larger investment in data curation, computational resources, and MLOps infrastructure than zero-shot inference, and is generally justified under specific conditions:

- **Sufficient asset-specific historical data has accumulated**: typically hundreds to thousands of examples (depending on model size and task complexity) of the target asset's or asset class's historical behavior are needed to fine-tune without significant overfitting risk.
- **Zero-shot or few-shot performance has been benchmarked and found insufficient**: as emphasized under Zero Shot and Few Shot Forecasting with Pretrained Transformers, fine-tuning should be pursued in response to a demonstrated accuracy gap on the target task, not adopted by default.
- **The target domain diverges meaningfully from the pretraining distribution**: industrial sensor data (vibration, thermal, electrical current) often has statistical characteristics — noise profiles, sampling patterns, failure-driven regime shifts — that differ from the general-purpose corpora (web traffic, finance, weather) most foundation models are primarily pretrained on, and fine-tuning helps close this domain gap, connecting to the domain shift considerations discussed under Cross Domain Generalization Challenges.
- **Accuracy requirements justify the additional investment**: for high-value, safety-critical, or high-failure-cost assets, the incremental accuracy improvement from fine-tuning is more likely to justify its cost than for low-criticality assets where zero-shot performance may already be adequate.

```mermaid
flowchart TD
    A["Pretrained Time Series Foundation Model"] --> B{"Benchmark Zero-Shot Performance<br/>on Target Asset Data"}
    B -->|"Sufficient"| C["Deploy Zero-Shot"]
    B -->|"Insufficient"| D{"Sufficient Target Data Available?"}
    D -->|"Small amount"| E["Few-Shot Adaptation<br/>(see prior topic)"]
    D -->|"Moderate to large amount"| F["Full Fine-Tuning"]
    F --> G["Select Fine-Tuning Strategy"]
    G --> H["Full Parameter Fine-Tuning"]
    G --> I["Parameter-Efficient Fine-Tuning<br/>(LoRA, adapters, output-head-only)"]
    H --> J["Validate Against Zero-Shot Baseline"]
    I --> J
    J --> K["Deploy Fine-Tuned Model"]
```

### Fine-Tuning Strategies

**Full Parameter Fine-Tuning**

All (or nearly all) of the pretrained model's parameters are updated using the target-domain data, typically with a small learning rate to avoid catastrophically overwriting useful pretrained representations, following the general principles introduced under Transfer Learning Fundamentals for Predictive Maintenance.

**Key Points**

- Full fine-tuning generally requires the most target-domain data among the available strategies to avoid overfitting, given the large number of trainable parameters relative to typical industrial dataset sizes.
- Full fine-tuning also requires the most computational resources (GPU memory and compute) since gradients must be computed and stored for the entire parameter set, which can be a meaningful constraint for larger foundation model variants.

**Parameter-Efficient Fine-Tuning (PEFT)**

Rather than updating all parameters, parameter-efficient fine-tuning techniques update only a small subset of parameters or introduce a small number of new trainable parameters while keeping the bulk of the pretrained model frozen, substantially reducing both computational cost and overfitting risk relative to full fine-tuning.

- **Low-Rank Adaptation (LoRA)**: introduces small, trainable low-rank matrices that are added to specific weight matrices within the transformer architecture (commonly the attention layers), while the original pretrained weights remain frozen. This dramatically reduces the number of trainable parameters relative to full fine-tuning, often by one to two orders of magnitude, while retaining much of the adaptation benefit for many tasks.
- **Adapter layers**: small additional neural network modules inserted between existing pretrained layers, with only the adapter parameters trained while the original pretrained weights remain frozen.
- **Output-head-only fine-tuning**: only the final prediction head (which maps internal representations to forecast outputs) is retrained, with the entire pretrained backbone frozen; this is the most parameter-efficient approach but also the most limited in its capacity to adapt internal representations to substantially different target-domain characteristics.

```python
# Illustrative LoRA-style fine-tuning pattern for a pretrained TSFM
# (exact implementation depends on the specific model architecture and
# available fine-tuning libraries; verify against current documentation)

import torch
import torch.nn as nn

class LoRALayer(nn.Module):
    def __init__(self, in_features, out_features, rank=8, alpha=16):
        super().__init__()
        self.lora_A = nn.Parameter(torch.randn(rank, in_features) * 0.01)
        self.lora_B = nn.Parameter(torch.zeros(out_features, rank))
        self.scaling = alpha / rank

    def forward(self, x):
        return (x @ self.lora_A.T @ self.lora_B.T) * self.scaling

# Wrap existing frozen linear layers with a LoRA adapter
class LoRALinear(nn.Module):
    def __init__(self, base_linear, rank=8, alpha=16):
        super().__init__()
        self.base_linear = base_linear
        for param in self.base_linear.parameters():
            param.requires_grad = False
        self.lora = LoRALayer(
            base_linear.in_features, base_linear.out_features, rank, alpha
        )

    def forward(self, x):
        return self.base_linear(x) + self.lora(x)

# Apply to attention projection layers of the pretrained foundation model
for name, module in pretrained_model.named_modules():
    if isinstance(module, nn.Linear) and "attention" in name:
        parent_name, attr_name = name.rsplit(".", 1)
        parent_module = pretrained_model.get_submodule(parent_name)
        setattr(parent_module, attr_name, LoRALinear(module))

# Only LoRA parameters are trainable
trainable_params = [p for p in pretrained_model.parameters() if p.requires_grad]
optimizer = torch.optim.Adam(trainable_params, lr=1e-4)
```

**Output**

This pattern produces a fine-tuned model where the original pretrained weights remain unchanged (frozen), and only the small LoRA adapter matrices are updated during training on target-domain data. At inference time, the adapted behavior comes from the combination of the frozen base output and the LoRA adjustment. [Unverified: exact implementation details, supported layers, and available libraries for applying LoRA-style fine-tuning vary by specific foundation model architecture, and current model-specific documentation or community tooling should be consulted before implementation.]

### Comparison of Fine-Tuning Strategies

| Strategy | Trainable Parameters | Data Requirement | Overfitting Risk | Computational Cost | Adaptation Capacity |
| --- | --- | --- | --- | --- | --- |
| Full fine-tuning | All model parameters | High | Highest (without sufficient data) | Highest | Highest |
| LoRA / adapter-based PEFT | Small subset (added parameters) | Moderate | Lower | Lower | Moderate to high |
| Output-head-only | Final layer(s) only | Low | Lowest | Lowest | Limited |

### Asset-Specific Fine-Tuning Workflow

**Data Curation**

- **Representative historical coverage**: fine-tuning data should span a representative range of the target asset's normal operating conditions, and ideally include examples of degradation trends or anomalous periods if the fine-tuning objective includes improving sensitivity to those patterns, subject to appropriate handling of any associated failure/anomaly labels as discussed under Distinguishing Failure Event Prediction from Degradation Trajectory Forecasting.
- **Consistent preprocessing with the pretrained model's expectations**: input scaling, normalization, and sampling rate handling should be consistent with what the base foundation model expects, since inconsistent preprocessing can undermine the benefit of starting from pretrained weights.
- **Temporal train/validation/test splitting**: as with any time series modeling task, splits should respect temporal ordering (training on earlier data, validating and testing on later data) rather than random splitting, to avoid data leakage and to produce a realistic estimate of deployment performance.

**Training Configuration**

- **Learning rate selection**: fine-tuning learning rates are typically substantially smaller than those used for training from scratch, to avoid catastrophic forgetting of useful pretrained representations, consistent with the general fine-tuning guidance under Transfer Learning Fundamentals for Predictive Maintenance.
- **Early stopping based on validation performance**: given the relatively small size of most asset-specific fine-tuning datasets relative to the original pretraining corpus, monitoring validation loss and stopping training before overfitting begins is an important safeguard.
- **Layer-wise learning rate scheduling**: as with general fine-tuning practice, using smaller learning rates for earlier/more general layers and larger learning rates for later/more task-specific layers can help balance retention of general pretrained knowledge against adaptation to asset-specific patterns.

### Worked Example: Fine-Tuning for Compressor Vibration Forecasting

**Scenario**: a zero-shot TimesFM or Chronos forecast on a specific compressor's vibration RMS trend shows acceptable but suboptimal accuracy; six months of historical vibration data are available for this specific compressor.

```python
import torch
from torch.utils.data import DataLoader, TensorDataset

# Prepare fine-tuning dataset from asset-specific historical data
def create_fine_tuning_windows(series, context_length, horizon):
    X, y = [], []
    for i in range(len(series) - context_length - horizon):
        X.append(series[i:i+context_length])
        y.append(series[i+context_length:i+context_length+horizon])
    return torch.tensor(X, dtype=torch.float32), torch.tensor(y, dtype=torch.float32)

context_length, horizon = 512, 48
X_train, y_train = create_fine_tuning_windows(
    compressor_vibration_history[:4000], context_length, horizon
)
X_val, y_val = create_fine_tuning_windows(
    compressor_vibration_history[4000:4800], context_length, horizon
)

train_loader = DataLoader(TensorDataset(X_train, y_train), batch_size=16, shuffle=True)

# Fine-tune with early stopping based on validation loss
best_val_loss = float("inf")
patience_counter = 0
patience = 5

for epoch in range(max_epochs):
    model.train()
    for x_batch, y_batch in train_loader:
        optimizer.zero_grad()
        forecast = model(x_batch)
        loss = torch.nn.functional.mse_loss(forecast, y_batch)
        loss.backward()
        optimizer.step()

    model.eval()
    with torch.no_grad():
        val_forecast = model(X_val)
        val_loss = torch.nn.functional.mse_loss(val_forecast, y_val).item()

    if val_loss < best_val_loss:
        best_val_loss = val_loss
        patience_counter = 0
        best_model_state = {k: v.clone() for k, v in model.state_dict().items()}
    else:
        patience_counter += 1
        if patience_counter >= patience:
            break

model.load_state_dict(best_model_state)
```

**Output**

The resulting fine-tuned `model` reflects patterns specific to this compressor's vibration behavior, restored to its best validation-loss checkpoint via early stopping to reduce overfitting risk. This fine-tuned model should then be benchmarked against the original zero-shot forecast on a held-out test period to confirm genuine improvement before replacing the zero-shot pipeline in production. [Unverified: whether fine-tuning produces a meaningful accuracy improvement over zero-shot performance for this specific compressor depends on how much the asset's true behavior diverges from patterns already captured during the foundation model's pretraining, and must be empirically validated rather than assumed.]

### Fleet-Level vs. Per-Asset Fine-Tuning

| Approach | Description | Tradeoffs |
| --- | --- | --- |
| Per-asset fine-tuning | A separate fine-tuned model (or adapter) is maintained for each individual asset | Maximizes asset-specific accuracy; higher MLOps overhead (many model artifacts to manage); requires substantial per-asset historical data |
| Fleet-level fine-tuning | A single fine-tuned model is trained on pooled data across a fleet of similar assets | Reduces MLOps overhead; benefits from pooled data volume; may underperform on assets with atypical behavior relative to the fleet |
| Fleet-level base + per-asset adapters | A shared fine-tuned base model with lightweight, asset-specific PEFT adapters (e.g., small LoRA modules per asset) | Balances shared learning with asset-specific adaptation; adapters are lightweight to store and swap, reducing per-asset storage/compute overhead relative to full per-asset models |

**Key Points**

- The fleet-level base plus per-asset lightweight adapter pattern is often an attractive middle ground for industrial deployments with many similar assets, since it avoids the MLOps burden of maintaining fully separate large models per asset while still allowing meaningful asset-specific adaptation, leveraging the parameter efficiency of LoRA-style techniques described above.
- This pattern also connects naturally to the domain adaptation and transfer learning considerations discussed under Domain Adaptation Across Machines and Operating Conditions, where fleet heterogeneity is addressed through explicit distributional alignment techniques; here, lightweight per-asset adapters serve a related purpose through parameter-efficient adaptation rather than distributional alignment.

### Evaluation and Validation

- **Always benchmark against the zero-shot baseline on held-out data**: the value of fine-tuning is only established by a genuine, validated improvement over zero-shot performance on data not used during fine-tuning; fine-tuning should not be assumed beneficial by default.
- **Evaluate on the actual downstream task, not just forecast accuracy in isolation**: for predictive maintenance, this often means evaluating how the fine-tuned forecasts perform when used for anomaly detection, threshold-crossing RUL estimation, or other downstream tasks described under Distinguishing Failure Event Prediction from Degradation Trajectory Forecasting, since improved raw forecast accuracy metrics do not automatically guarantee improved downstream decision quality.
- **Monitor for degraded generalization outside the fine-tuning data's coverage**: a model fine-tuned narrowly on a specific asset's historical operating conditions may lose some of the broader generalization capability of the original pretrained model, potentially degrading performance if that asset's future operating conditions shift meaningfully outside the fine-tuning data's range.

### Common Challenges

- **Insufficient target data leading to overfitting**: attempting full fine-tuning with too little asset-specific data risks overfitting to the limited training examples, producing a model that performs worse than the original zero-shot baseline on genuinely new data; parameter-efficient fine-tuning approaches are generally preferred when target data is limited.
- **MLOps overhead of maintaining many fine-tuned models**: per-asset fine-tuning at fleet scale can produce a large number of individually versioned model artifacts, requiring careful model registry, versioning, and monitoring infrastructure to manage reliably, motivating the fleet-level and adapter-based patterns discussed above.
- **Catastrophic forgetting of useful pretrained generalization**: aggressive fine-tuning, particularly full parameter fine-tuning with too high a learning rate relative to the amount of available data, can degrade the model's originally strong zero-shot generalization capability, which may be valuable to retain for handling future, previously unseen operating conditions.
- **Fine-tuning data drift over an asset's lifetime**: a model fine-tuned on an asset's historical behavior may become less accurate as the asset ages and its behavior genuinely changes (relating to the concept drift considerations discussed under Cross Domain Generalization Challenges), motivating periodic re-fine-tuning or ongoing monitoring for performance degradation.

### Best Practices

- Default to parameter-efficient fine-tuning techniques (LoRA, adapters) over full parameter fine-tuning when target-domain data is limited, given their reduced overfitting risk and computational cost.
- Always validate fine-tuned model performance against the zero-shot baseline on genuinely held-out data before replacing a zero-shot pipeline in production, quantifying the actual improvement achieved.
- Consider fleet-level base models combined with lightweight, per-asset adapters as a scalable middle ground between fully shared zero-shot models and fully separate per-asset fine-tuned models, particularly for large fleets of similar assets.
- Evaluate fine-tuned models on downstream predictive maintenance decision quality (anomaly detection accuracy, RUL estimation error), not solely on raw forecast accuracy metrics, to ensure genuine operational value.
- Establish monitoring for fine-tuned model performance degradation over time, and plan for periodic re-fine-tuning as asset behavior evolves or as additional historical data accumulates.

**Related Topics**

- Overview of the Chronos TimesFM Moirai and Lag Llama Model Families
- Zero Shot and Few Shot Forecasting with Pretrained Transformers
- Transfer Learning Fundamentals for Predictive Maintenance
- Cross Domain Generalization Challenges
- Distinguishing Failure Event Prediction from Degradation Trajectory Forecasting
- Parameter-Efficient Fine-Tuning Techniques (LoRA, Adapters)
- MLOps for Foundation Model Deployment and Monitoring
- Model Versioning and Registry Management at Fleet Scale