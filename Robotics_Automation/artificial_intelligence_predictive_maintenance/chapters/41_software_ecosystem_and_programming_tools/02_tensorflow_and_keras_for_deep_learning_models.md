## TensorFlow and Keras for Deep Learning Models


### Overview

TensorFlow is an open-source numerical computation and machine learning platform developed by Google, built around dataflow graphs and automatic differentiation. Keras is a high-level neural network API that ships as TensorFlow's official high-level interface (`tf.keras`), providing a user-friendly abstraction over TensorFlow's lower-level tensor operations. Together they form the dominant stack for building, training, and deploying deep learning models used in predictive maintenance, including failure classification, remaining-useful-life (RUL) regression, and anomaly detection on sensor time-series data.

### Why This Stack Matters for Predictive Maintenance

Predictive maintenance workloads typically involve:

- High-dimensional multivariate sensor streams (vibration, temperature, pressure, current draw)
- Sequential/temporal dependencies requiring recurrent or convolutional architectures
- Imbalanced datasets (failures are rare events)
- Need for both cloud-scale training and edge deployment (TensorFlow Lite on embedded sensors/PLCs)

TensorFlow/Keras supports the entire pipeline: data ingestion (`tf.data`), model definition, distributed training, and deployment (TensorFlow Serving, TensorFlow Lite, TensorFlow.js).

### Core Architecture

```mermaid
flowchart TD
    A[Raw Sensor Data] --> B[tf.data.Dataset Pipeline]
    B --> C[Preprocessing / Normalization Layers]
    C --> D[Keras Model - Sequential or Functional API]
    D --> E[Training Loop - model.fit or Custom GradientTape]
    E --> F[Trained Model - SavedModel Format]
    F --> G[TensorFlow Serving - Cloud Inference]
    F --> H[TensorFlow Lite - Edge Deployment]
    F --> I[TensorBoard - Monitoring and Evaluation]
```

### Relationship Between TensorFlow and Keras

TensorFlow provides the low-level computational engine: tensors, automatic differentiation via `GradientTape`, device placement (CPU/GPU/TPU), and graph execution optimizations (`tf.function`). Keras provides three API styles built on top of this engine:

1. **Sequential API** — linear stack of layers, simplest for feed-forward or single-input/output models
2. **Functional API** — directed acyclic graphs of layers, supports multi-input/multi-output and shared layers
3. **Subclassing API** — full object-oriented control by subclassing `tf.keras.Model`, used for custom forward-pass logic

### Installation and Environment Setup

```bash
# CPU-only installation
pip install tensorflow

# GPU support (TensorFlow >= 2.x auto-detects CUDA/cuDNN if installed correctly)
pip install tensorflow[and-cuda]

# Verify GPU visibility
python -c "import tensorflow as tf; print(tf.config.list_physical_devices('GPU'))"
```

[Unverified] Exact package names and CUDA/cuDNN version compatibility change across TensorFlow releases; consult the official installation matrix for the specific TensorFlow version being deployed before provisioning infrastructure.

### Data Pipeline with `tf.data`

For predictive maintenance, sensor data is typically windowed into fixed-length sequences before being fed to a model.

```python
import tensorflow as tf
import numpy as np

# Assume sensor_data shape: (num_samples, num_features)
def make_windowed_dataset(sensor_data, labels, window_size=50, batch_size=32):
    dataset = tf.keras.utils.timeseries_dataset_from_array(
        data=sensor_data,
        targets=labels[window_size:],
        sequence_length=window_size,
        batch_size=batch_size,
        shuffle=True
    )
    return dataset.prefetch(tf.data.AUTOTUNE)

train_ds = make_windowed_dataset(train_sensor_array, train_labels)
```

`prefetch(tf.data.AUTOTUNE)` overlaps data preprocessing with model execution, reducing input-pipeline bottlenecks during training.

### Building a Predictive Maintenance Model (Functional API)

A common architecture for RUL prediction combines 1D convolutions (local temporal feature extraction) with LSTM layers (long-range temporal dependencies):

```python
from tensorflow.keras import layers, Model, Input

def build_rul_model(window_size, num_features):
    inputs = Input(shape=(window_size, num_features), name="sensor_window")

    x = layers.Conv1D(filters=64, kernel_size=3, activation="relu")(inputs)
    x = layers.BatchNormalization()(x)
    x = layers.MaxPooling1D(pool_size=2)(x)

    x = layers.LSTM(64, return_sequences=True)(x)
    x = layers.LSTM(32)(x)

    x = layers.Dense(32, activation="relu")(x)
    x = layers.Dropout(0.3)(x)
    output = layers.Dense(1, activation="linear", name="rul_estimate")(x)

    model = Model(inputs=inputs, outputs=output, name="rul_predictor")
    return model

model = build_rul_model(window_size=50, num_features=14)
model.summary()
```

### Compilation and Training

```python
model.compile(
    optimizer=tf.keras.optimizers.Adam(learning_rate=1e-3),
    loss="mse",
    metrics=["mae", tf.keras.metrics.RootMeanSquaredError()]
)

callbacks = [
    tf.keras.callbacks.EarlyStopping(patience=10, restore_best_weights=True),
    tf.keras.callbacks.ModelCheckpoint("best_rul_model.keras", save_best_only=True),
    tf.keras.callbacks.TensorBoard(log_dir="./logs")
]

history = model.fit(
    train_ds,
    validation_data=val_ds,
    epochs=100,
    callbacks=callbacks
)
```

`EarlyStopping` with `restore_best_weights=True` reverts model weights to the epoch with the best monitored validation metric, mitigating overfitting on limited failure-event data.

### Classification Variant: Failure Mode Detection

For discrete failure classification rather than RUL regression, the output layer and loss function change:

```python
output = layers.Dense(num_failure_classes, activation="softmax")(x)

model.compile(
    optimizer="adam",
    loss="sparse_categorical_crossentropy",
    metrics=["accuracy", tf.keras.metrics.AUC()]
)
```

For imbalanced failure classes (the typical case), `class_weight` can be passed to `model.fit()`, or focal loss can be implemented as a custom loss function to down-weight easily classified majority-class (healthy) samples.

$$FL(p_t) = -\alpha_t (1 - p_t)^\gamma \log(p_t)$$

Here $\gamma$ controls the down-weighting of well-classified examples and $\alpha_t$ balances class frequency.

### Custom Training Loops with `GradientTape`

When behavior beyond `model.fit()` is required (e.g., custom loss weighting per sensor, adversarial training, or multi-objective optimization), TensorFlow exposes explicit gradient computation:

```python
optimizer = tf.keras.optimizers.Adam(1e-3)
loss_fn = tf.keras.losses.MeanSquaredError()

@tf.function
def train_step(x_batch, y_batch):
    with tf.GradientTape() as tape:
        predictions = model(x_batch, training=True)
        loss = loss_fn(y_batch, predictions)
    gradients = tape.gradient(loss, model.trainable_variables)
    optimizer.apply_gradients(zip(gradients, model.trainable_variables))
    return loss
```

The `@tf.function` decorator traces the Python function into a static computation graph, which generally improves execution speed compared to eager mode, though actual speedup is workload- and hardware-dependent.

### Handling Multivariate Sensor Fusion (Multi-Input Models)

Predictive maintenance systems often combine heterogeneous inputs (vibration time-series, static metadata like machine age, categorical maintenance history). The Functional API supports this directly:

```python
ts_input = Input(shape=(window_size, num_sensors), name="timeseries")
meta_input = Input(shape=(num_static_features,), name="metadata")

ts_branch = layers.LSTM(32)(ts_input)
meta_branch = layers.Dense(16, activation="relu")(meta_input)

merged = layers.concatenate([ts_branch, meta_branch])
merged = layers.Dense(32, activation="relu")(merged)
output = layers.Dense(1)(merged)

model = Model(inputs=[ts_input, meta_input], outputs=output)
```

### Model Evaluation for Predictive Maintenance

**Key Points**

- Standard accuracy is often misleading for rare-failure classification; prefer precision, recall, F1, and AUC-PR (precision-recall) over AUC-ROC for highly imbalanced datasets
- For RUL regression, report RMSE alongside a scoring function that penalizes late predictions more heavily than early predictions, since predicting failure too late has higher operational cost than predicting it too early
- Always evaluate on a held-out set partitioned by asset/unit ID (not randomly by row) to prevent temporal leakage across the same machine's lifecycle

### Deployment Pathways

```mermaid
flowchart LR
    A[Trained Keras Model .keras] --> B{Deployment Target}
    B --> C[TensorFlow Serving - REST or gRPC API]
    B --> D[TensorFlow Lite - Edge Device or PLC Gateway]
    B --> E[TensorFlow.js - Browser Dashboard]
    C --> F[Cloud Monitoring Dashboard]
    D --> G[On-Machine Real-Time Inference]
```

```python
# Export for TensorFlow Serving
model.export("saved_model_dir")

# Convert for edge deployment
converter = tf.lite.TFLiteConverter.from_saved_model("saved_model_dir")
tflite_model = converter.convert()
with open("rul_model.tflite", "wb") as f:
    f.write(tflite_model)
```

TensorFlow Lite conversion applies graph optimizations and can additionally apply post-training quantization (`converter.optimizations = [tf.lite.Optimize.DEFAULT]`) to reduce model size and inference latency for constrained edge hardware, at the cost of some numerical precision.

### Monitoring and Explainability

- **TensorBoard** — visualizes loss curves, learning rate schedules, and weight histograms during training
- **SHAP / Integrated Gradients** — commonly paired with TensorFlow models to attribute sensor-level feature importance to predictions, which is important in maintenance contexts where technicians need actionable root-cause signals rather than opaque risk scores

### Common Pitfalls

- **Data leakage across time**: shuffling before windowing can leak future sensor readings into training windows; window first, then split by asset/time
- **Ignoring class imbalance**: training on raw imbalanced failure data without `class_weight`, oversampling, or focal loss typically biases the model toward predicting "healthy"
- **Overfitting on unit-specific noise**: excessively deep LSTM stacks on a small number of unique physical assets found in typical PdM datasets can memorize per-unit degradation curves rather than generalizable degradation physics [Inference — this depends on dataset size and regularization used, but is a frequently reported failure mode in PdM literature]

### Example: Minimal End-to-End Snippet

```python
import tensorflow as tf
from tensorflow.keras import layers, Model

# 1. Data
train_ds = tf.keras.utils.timeseries_dataset_from_array(
    X_train, y_train, sequence_length=30, batch_size=32
)

# 2. Model
inputs = tf.keras.Input(shape=(30, X_train.shape[-1]))
x = layers.LSTM(64)(inputs)
x = layers.Dense(16, activation="relu")(x)
outputs = layers.Dense(1)(x)
model = Model(inputs, outputs)

# 3. Compile & Train
model.compile(optimizer="adam", loss="mse", metrics=["mae"])
model.fit(train_ds, epochs=20)

# 4. Save
model.export("pdm_model")
```

**Next Steps**

- LSTM, GRU, and Temporal Convolutional Networks (TCN) for sequence modeling
- Autoencoders and Variational Autoencoders for unsupervised anomaly detection on sensor data
- Transfer learning across similar machine fleets using pretrained encoders
- Distributed training strategies (`tf.distribute.MirroredStrategy`) for large sensor fleets
- Hyperparameter tuning with Keras Tuner
- Feature engineering for vibration analysis (FFT, wavelet transforms) as model inputs
- Model versioning and MLOps pipelines (TensorFlow Extended / TFX) for continuous retraining
- Integration with PyTorch as an alternative framework for comparison