## Model Compression and Quantization


### Definition and Conceptual Overview

Model Compression and Quantization encompass a family of techniques for reducing the memory footprint, computational cost, and energy consumption of trained machine learning models, enabling their deployment on resource-constrained edge hardware such as industrial gateways, microcontrollers, and embedded AI accelerators. In predictive maintenance contexts, these techniques are essential when a model developed and trained on a full-precision cloud infrastructure must run inference directly on plant-floor hardware with limited memory, compute, and power budgets, often under real-time latency constraints.

### Why Compression Matters for Predictive Maintenance Edge Deployment

**Key Points**

- Industrial edge devices (microcontrollers, industrial PCs, embedded accelerators) typically have orders of magnitude less memory and compute than cloud training infrastructure, making direct deployment of large uncompressed models infeasible.
- High-frequency sensor monitoring (e.g., vibration analysis sampled in the kHz range for bearing fault detection) requires inference to complete well within the sampling interval, making inference latency a hard constraint rather than a soft optimization target.
- Battery-powered or energy-harvesting sensor nodes require minimizing per-inference energy consumption, since inference workload directly affects operational battery life.
- Reduced model size also lowers the bandwidth cost of over-the-air (OTA) model updates across a distributed fleet of edge devices.

### Taxonomy of Compression Techniques

```mermaid
flowchart TB
    A[Model Compression Techniques (svg_diagram)] --> B[Quantization]
    A --> C[Pruning]
    A --> D[Knowledge Distillation]
    A --> E[Low-Rank Factorization]
    A --> F[Architecture-Level Efficiency]

    B --> B1[Post-Training Quantization]
    B --> B2[Quantization-Aware Training]
    B --> B3[Dynamic Quantization]

    C --> C1[Unstructured Pruning]
    C --> C2[Structured Pruning]
    C --> C3[Magnitude-Based Pruning]

    D --> D1[Teacher-Student Training]
    D --> D2[Soft-Label Distillation]

    E --> E1[SVD Weight Factorization]
    E --> E2[Tensor Decomposition]

    F --> F1[Neural Architecture Search - NAS]
    F --> F2[Efficient Blocks - Depthwise Separable Convolutions]
```

### Quantization

Quantization reduces the numerical precision used to represent a model's weights and/or activations, most commonly converting 32-bit floating-point (FP32) values to 8-bit integers (INT8), though 16-bit float (FP16), 4-bit, and binary/ternary quantization schemes also exist for more aggressive compression.

The core mapping from a floating-point value $x$ to its quantized integer representation $q$ uses a scale factor $s$ and zero-point $z$:

$$q = \text{round}\left(\frac{x}{s}\right) + z$$

with the dequantization (reconstruction) given by:

$$\hat{x} = s \cdot (q - z)$$

The scale $s$ is typically derived from the observed range of values: $s = \frac{x_{max} - x_{min}}{q_{max} - q_{min}}$.

**Key Points**

- **Post-Training Quantization (PTQ)**: Applied to an already-trained full-precision model, using a small calibration dataset to determine appropriate scale/zero-point parameters. This is the simplest approach, requiring no retraining, but can incur greater accuracy loss for models sensitive to precision reduction.
- **Quantization-Aware Training (QAT)**: Simulates quantization effects during training itself (via "fake quantization" nodes that round-trip through the quantization/dequantization mapping in the forward pass while retaining full-precision gradients in the backward pass), typically yielding better accuracy retention than PTQ at the cost of requiring access to the training pipeline and additional training time.
- **Dynamic Quantization**: Weights are quantized statically ahead of time, but activations are quantized dynamically at inference time based on the observed range of each input batch, offering a middle ground between PTQ simplicity and QAT accuracy in certain frameworks.

**Example**

Post-training INT8 quantization using TensorFlow Lite for a bearing-fault classification model:

```python
import tensorflow as tf

model = tf.keras.models.load_model("bearing_fault_classifier.h5")
converter = tf.lite.TFLiteConverter.from_keras_model(model)
converter.optimizations = [tf.lite.Optimize.DEFAULT]

def representative_dataset():
    for sample in calibration_dataset:  # ~100-500 representative samples
        yield [sample.astype("float32")]

converter.representative_dataset = representative_dataset
converter.target_spec.supported_ops = [tf.lite.OpsSet.TFLITE_BUILTINS_INT8]
converter.inference_input_type = tf.int8
converter.inference_output_type = tf.int8

quantized_model = converter.convert()
with open("bearing_classifier_int8.tflite", "wb") as f:
    f.write(quantized_model)
```

Quantization-aware training using the same framework's QAT API:

```python
import tensorflow_model_optimization as tfmot

quantize_model = tfmot.quantization.keras.quantize_model
q_aware_model = quantize_model(model)

q_aware_model.compile(
    optimizer="adam",
    loss="sparse_categorical_crossentropy",
    metrics=["accuracy"]
)

# Fine-tune with quantization-aware training for a few epochs
q_aware_model.fit(train_data, train_labels, epochs=5, validation_split=0.1)

converter = tf.lite.TFLiteConverter.from_keras_model(q_aware_model)
converter.optimizations = [tf.lite.Optimize.DEFAULT]
qat_tflite_model = converter.convert()
```

### Pruning

Pruning removes redundant or low-importance weights, neurons, or entire structural units (channels, filters, layers) from a trained network, exploiting the empirical observation that many trained neural networks are significantly over-parameterized relative to what is needed to preserve their learned function.

| Pruning Type | Granularity | Hardware Speedup | Typical Accuracy Impact |
| --- | --- | --- | --- |
| Unstructured (weight-level) | Individual weights set to zero | Requires specialized sparse-matrix hardware/libraries to realize speedup | Can achieve high sparsity (>90%) with modest accuracy loss |
| Structured (channel/filter-level) | Entire channels or filters removed | Directly reduces dense computation on standard hardware | Generally lower achievable sparsity for equivalent accuracy retention |
| Layer-level | Entire layers removed | Significant compute reduction | Highest risk of accuracy degradation; typically requires careful layer selection |

**Key Points**

- **Magnitude-based pruning** removes weights with the smallest absolute value under the premise that they contribute least to the model's output, and is typically applied iteratively with fine-tuning between pruning rounds to recover accuracy.
- **Structured pruning** is generally preferred for edge deployment on standard (non-sparsity-optimized) hardware, since removing entire channels/filters produces a genuinely smaller dense model that runs faster on conventional accelerators, whereas unstructured pruning's theoretical FLOP reduction often does not translate to real latency improvement without specialized sparse compute support. [Inference: the degree of realized speedup from unstructured pruning is highly hardware- and library-dependent, and should be benchmarked on the actual target deployment hardware rather than assumed from sparsity ratio alone.]

**Example**

Iterative magnitude pruning using TensorFlow Model Optimization Toolkit:

```python
import tensorflow_model_optimization as tfmot

prune_low_magnitude = tfmot.sparsity.keras.prune_low_magnitude

pruning_params = {
    "pruning_schedule": tfmot.sparsity.keras.PolynomialDecay(
        initial_sparsity=0.0,
        final_sparsity=0.75,
        begin_step=0,
        end_step=2000
    )
}

model_for_pruning = prune_low_magnitude(model, **pruning_params)
model_for_pruning.compile(optimizer="adam", loss="sparse_categorical_crossentropy", metrics=["accuracy"])

callbacks = [tfmot.sparsity.keras.UpdatePruningStep()]
model_for_pruning.fit(train_data, train_labels, epochs=10, callbacks=callbacks)

# Strip pruning wrappers to produce final deployable model
final_model = tfmot.sparsity.keras.strip_pruning(model_for_pruning)
```

### Knowledge Distillation

Knowledge distillation trains a smaller "student" model to reproduce the behavior of a larger, more accurate "teacher" model, transferring the teacher's learned decision boundaries into a more compact architecture suitable for edge deployment.

The distillation loss typically combines a standard supervised loss against ground-truth labels with a term encouraging the student's output distribution to match the teacher's "soft" output probabilities (logits scaled by a temperature parameter $T$):

$$\mathcal{L} = \alpha \cdot \mathcal{L}_{hard}(y, \hat{y}_{student}) + (1 - \alpha) \cdot \mathcal{L}_{soft}(\text{softmax}(z_{teacher}/T), \text{softmax}(z_{student}/T))$$

where $z_{teacher}$ and $z_{student}$ are pre-softmax logits, $T$ is a temperature hyperparameter that softens the probability distribution to expose more information about the teacher's relative class confidences, and $\alpha$ balances the two loss terms.

**Key Points**

- Distillation is particularly useful in predictive maintenance when a large ensemble model or deep architecture trained on extensive historical fleet data achieves strong accuracy in the cloud but is too large for edge deployment; a distilled student model can approximate this accuracy in a fraction of the parameter count.
- The soft-label term provides richer training signal than hard labels alone, since the teacher's relative confidence across non-target classes (e.g., a bearing fault classifier's teacher assigning modest probability to an adjacent fault type) conveys information about learned similarity structure that hard labels discard.

### Low-Rank Factorization

Low-rank factorization decomposes a weight matrix $W \in \mathbb{R}^{m \times n}$ into the product of two smaller matrices $W \approx UV$, where $U \in \mathbb{R}^{m \times k}$ and $V \in \mathbb{R}^{k \times n}$ with $k \ll \min(m,n)$, reducing the parameter count from $mn$ to $k(m+n)$.

**Key Points**

- This technique is most effective on models with large fully-connected or embedding layers, where weight matrices often exhibit significant redundancy that a lower-rank approximation captures with limited accuracy loss.
- Singular Value Decomposition (SVD) is the most common method for computing the factorization, retaining only the top-$k$ singular values/vectors.

### Comparative Trade-offs

| Technique | Typical Size Reduction | Typical Latency Improvement | Requires Retraining? | Accuracy Risk |
| --- | --- | --- | --- | --- |
| Post-Training Quantization (INT8) | ~4x | Often 2-4x on supporting hardware | No | Low to moderate |
| Quantization-Aware Training | ~4x | Often 2-4x on supporting hardware | Yes | Low |
| Structured Pruning | 2-10x (application-dependent) | Proportional to sparsity on standard hardware | Yes (fine-tuning) | Moderate |
| Unstructured Pruning | Up to 10x+ (sparsity ratio) | Requires sparse-compute hardware to realize | Yes (fine-tuning) | Low to moderate (at high sparsity) |
| Knowledge Distillation | Application-dependent (student architecture choice) | Application-dependent | Yes (full training) | Low to moderate |
| Combined (Quantization + Pruning + Distillation) | Multiplicative, often 10-50x total | Substantial | Yes | Requires careful validation |

[Inference: The specific size reduction, latency improvement, and accuracy impact figures above represent commonly reported ranges in the compression literature; actual results are highly dependent on the specific model architecture, dataset, target hardware, and compression configuration, and should be empirically validated rather than assumed.]

### Compression Workflow for Predictive Maintenance Models

```mermaid
flowchart TD
    A[Train Full-Precision Model in Cloud (svg_diagram)] --> B[Establish Baseline Accuracy on Validation Set]
    B --> C[Apply Compression Technique]
    C --> D[Evaluate Compressed Model on Same Validation Set]
    D --> E{Accuracy Loss Acceptable?}
    E -->|No| F[Adjust Compression Aggressiveness /<br/>Fine-tune / Try QAT instead of PTQ]
    F --> C
    E -->|Yes| G[Benchmark Latency/Memory on Target Hardware]
    G --> H{Meets Latency/Memory Budget?}
    H -->|No| I[Apply Additional Compression Technique]
    I --> C
    H -->|Yes| J[Deploy to Edge Device]
    J --> K[Monitor Production Accuracy vs. Cloud Shadow Model]
```

**Output**

Illustrative benchmark comparison for a bearing-fault detection CNN before and after combined compression, in an example evaluation:

| Metric | Full-Precision (FP32) | INT8 Quantized | Quantized + Pruned (70%) |
| --- | --- | --- | --- |
| Model Size | 12.4 MB | 3.2 MB | 1.1 MB |
| Inference Latency (edge CPU) | 48 ms | 14 ms | 6 ms |
| Validation Accuracy | 97.8% | 97.1% | 95.9% |

This is an illustrative example structure for benchmark reporting, not a universal result; actual figures depend entirely on the specific model, dataset, and target hardware used. [Inference: presented as a representative benchmarking template rather than a verified universal outcome.]

### Validation Practices

**Key Points**

- **Task-specific accuracy metrics, not just top-line accuracy**: For imbalanced fault-detection datasets (rare failure events vs. abundant normal operation data), precision/recall on the minority failure class should be tracked separately, since aggregate accuracy can mask degraded rare-event detection after compression.
- **Shadow-mode comparison**: Running the compressed edge model alongside the original full-precision cloud model on live data (without acting on the edge model's output) before full cutover allows empirical measurement of real-world agreement rates.
- **Hardware-in-the-loop benchmarking**: Latency and memory figures measured on development machines often do not transfer directly to actual target edge hardware; benchmarking should be performed on the exact deployment hardware and firmware stack.
- Behavior of any specific compression technique's accuracy-latency trade-off is model- and dataset-dependent, and results reported for one architecture or domain should not be assumed to transfer directly to a different predictive maintenance use case without independent validation.

### Framework and Tooling Support

| Framework | Quantization Support | Pruning Support | Notes |
| --- | --- | --- | --- |
| TensorFlow Lite / TF Model Optimization Toolkit | PTQ, QAT, dynamic | Magnitude-based, structured | Widely used for microcontroller and mobile/edge deployment |
| PyTorch (torch.quantization, torch.ao.pruning) | PTQ, QAT, dynamic | Structured, unstructured | Native PyTorch ecosystem integration |
| ONNX Runtime | PTQ, QAT (via export) | Limited native; typically combined with source-framework pruning | Cross-framework deployment target |
| NVIDIA TensorRT | INT8, FP16 calibration | Structured sparsity support on supported GPUs | Optimized specifically for NVIDIA edge/embedded GPUs (Jetson series) |

### Conclusion

Model Compression and Quantization are essential enabling techniques for deploying predictive maintenance machine learning models on resource-constrained industrial edge hardware. Quantization reduces numerical precision to shrink memory footprint and accelerate inference, pruning removes redundant model structure, knowledge distillation transfers learned behavior into smaller architectures, and these techniques are frequently combined for multiplicative compression gains. Selecting and validating an appropriate compression strategy requires empirical benchmarking on the actual target hardware and careful attention to task-specific accuracy metrics — particularly for rare-event fault detection — rather than relying on aggregate accuracy or generically reported compression ratios from unrelated domains.

**Related Topics**

- Edge AI Architecture for Industrial Systems
- Quantization-Aware Training Implementation Details
- Neural Architecture Search for Edge-Constrained Models
- TinyML for Microcontroller-Based Sensor Nodes
- Hardware-Specific Inference Runtimes (TensorRT, TFLite, ONNX Runtime)
- Shadow-Mode Model Validation Strategies
- Federated Learning for Distributed Edge Model Updates
- Benchmarking Methodologies for Edge Inference Latency