## Python Programming for Data Science


### Overview

Python is the dominant language for data science and machine learning workflows, owing to its readable syntax, extensive scientific computing ecosystem, and strong library support for numerical computation, data manipulation, and model building. For predictive maintenance systems, Python provides the tooling to ingest sensor data, perform exploratory analysis, engineer features, and train/deploy ML models within a unified language environment.

### Core Python Data Structures

**Key Points**

| Structure | Mutability | Ordered | Typical Use in Data Science |
| --- | --- | --- | --- |
| `list` | Mutable | Yes | Sequential sensor readings, dynamic collections |
| `tuple` | Immutable | Yes | Fixed-size records (e.g., a single (timestamp, value) reading) |
| `dict` | Mutable | Yes (insertion order, Python 3.7+) | Key-value sensor metadata, configuration |
| `set` | Mutable | No | Unique sensor IDs, deduplication |

**Example**

```python
# Representing a single multi-sensor reading
reading = {
    "timestamp": "2026-09-26T08:00:00",
    "temperature": 78.4,
    "vibration_rms": 2.31,
    "pressure": 101.3
}

# A batch of readings as a list of dicts
readings = [reading, {"timestamp": "2026-09-26T08:01:00", "temperature": 78.6, "vibration_rms": 2.35, "pressure": 101.2}]

# Extract all temperature values via list comprehension
temps = [r["temperature"] for r in readings]
```

**List Comprehensions and Generator Expressions**

List comprehensions provide concise, readable transformations:

```python
# Flag high-vibration readings
alerts = [r for r in readings if r["vibration_rms"] > 3.0]

# Generator expression: memory-efficient for large sensor logs (lazy evaluation)
high_vib_gen = (r for r in readings if r["vibration_rms"] > 3.0)
```

[Fact] Generator expressions are evaluated lazily and do not construct the full list in memory, which is a documented Python behavior particularly relevant when streaming through very large historical sensor log files that would not otherwise fit in memory.

### NumPy for Numerical Computation

NumPy provides the `ndarray` object, enabling vectorized numerical operations far faster than equivalent pure-Python loops due to underlying compiled C implementations and contiguous memory layout.

```python
import numpy as np

# Vectorized operation on a batch of vibration readings
vibration = np.array([2.1, 2.3, 5.8, 2.4, 2.2])
mean = np.mean(vibration)
std = np.std(vibration)

# Z-score normalization (common preprocessing before feeding to a model)
z_scores = (vibration - mean) / std

# Boolean masking to identify anomalies (|z| > 2)
anomalies = vibration[np.abs(z_scores) > 2]
```

**Broadcasting**

NumPy broadcasting allows operations between arrays of different shapes without explicit loops:

```python
# Sensor readings matrix: (num_samples, num_sensors)
data = np.array([[78.4, 2.31, 101.3], [78.6, 2.35, 101.2], [80.1, 2.9, 100.9]])

# Per-sensor mean (broadcasts across rows)
sensor_means = data.mean(axis=0)  # shape (3,)
normalized = (data - sensor_means) / data.std(axis=0)  # broadcasts (3,) against (3,3)
```

### Pandas for Structured Data Manipulation

Pandas provides the `DataFrame` object, the standard structure for tabular sensor and event-log data in Python data science workflows.

```python
import pandas as pd

# Load a sensor log CSV with timestamp parsing
df = pd.read_csv("sensor_log.csv", parse_dates=["timestamp"])

# Set timestamp as index for time-series operations
df = df.set_index("timestamp")

# Resample to 5-minute averages (common for noisy high-frequency sensor data)
df_resampled = df.resample("5min").mean()

# Rolling window feature engineering (common in predictive maintenance)
df["vibration_rolling_mean"] = df["vibration_rms"].rolling(window=20).mean()
df["vibration_rolling_std"] = df["vibration_rms"].rolling(window=20).std()

# Filter rows exceeding a maintenance threshold
alerts = df[df["vibration_rms"] > df["vibration_rolling_mean"] + 3 * df["vibration_rolling_std"]]
```

**Merging Multi-Source Sensor Data**

```python
# Merging sensor readings with maintenance event logs on nearest timestamp
merged = pd.merge_asof(
    df.sort_index(),
    maintenance_log.sort_values("event_time"),
    left_index=True,
    right_on="event_time",
    direction="backward"
)
```

[Fact] `pd.merge_asof` is a documented pandas function specifically designed for merging time-ordered data on nearest-key matches, which is the standard approach for aligning irregular event logs with regularly sampled sensor streams.

### Working with Time-Series Sensor Data

```python
# Handling irregular timestamps and resampling
df = df.asfreq("1min")  # enforce regular frequency, introducing NaN for missing samples
df["temperature"] = df["temperature"].interpolate(method="linear")  # fill gaps

# Lag features for supervised RUL modeling
for lag in [1, 5, 10]:
    df[f"vibration_lag_{lag}"] = df["vibration_rms"].shift(lag)

# Rolling window statistics as engineered features
df["temp_rolling_max_1h"] = df["temperature"].rolling("1h").max()
```

### Scikit-learn for Classical Machine Learning

```python
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.preprocessing import StandardScaler
from sklearn.pipeline import Pipeline
from sklearn.metrics import classification_report

# Features and binary fault label
X = df[["temperature", "vibration_rms", "pressure", "vibration_rolling_std"]].dropna()
y = df.loc[X.index, "fault_label"]

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, stratify=y, random_state=42)

# Pipeline chaining preprocessing and model to prevent data leakage
pipeline = Pipeline([
    ("scaler", StandardScaler()),
    ("classifier", RandomForestClassifier(n_estimators=200, max_depth=10, random_state=42))
])

pipeline.fit(X_train, y_train)
y_pred = pipeline.predict(X_test)
print(classification_report(y_test, y_pred))
```

[Fact] Wrapping preprocessing and model steps in a scikit-learn `Pipeline` is a documented pattern that ensures the scaler is fit only on training data and consistently reapplied to test/validation data, preventing data leakage from test-set statistics into training.

### Deep Learning with PyTorch

For sequence-based predictive maintenance models (e.g., LSTM-based RUL prediction), PyTorch is a standard framework:

```python
import torch
import torch.nn as nn

class RULPredictor(nn.Module):
    def __init__(self, input_size, hidden_size=64, num_layers=2):
        super().__init__()
        self.lstm = nn.LSTM(input_size, hidden_size, num_layers, batch_first=True)
        self.fc = nn.Linear(hidden_size, 1)

    def forward(self, x):
        # x shape: (batch, sequence_length, num_features)
        lstm_out, (h_n, c_n) = self.lstm(x)
        # Use final hidden state for prediction
        out = self.fc(h_n[-1])
        return out

model = RULPredictor(input_size=4)
criterion = nn.MSELoss()
optimizer = torch.optim.Adam(model.parameters(), lr=1e-3)

# Training loop skeleton
for epoch in range(num_epochs):
    optimizer.zero_grad()
    predictions = model(X_batch)
    loss = criterion(predictions, y_batch)
    loss.backward()
    optimizer.step()
```

Below is a Mermaid diagram (fenced per specification) illustrating a typical Python data science pipeline for predictive maintenance:

```mermaid
flowchart LR
    A[Raw Sensor CSV/Database] --> B[pandas: Load and Clean]
    B --> C[pandas: Resample and Feature Engineer]
    C --> D[NumPy: Vectorized Transformations]
    D --> E[scikit-learn: Pipeline - Scale and Split]
    E --> F{Model Type}
    F -->|Classical ML| G[RandomForest / XGBoost]
    F -->|Deep Learning| H[PyTorch LSTM / CNN]
    G --> I[Evaluation: classification_report]
    H --> I
    I --> J[Deployment: joblib/ONNX export]
```

### Environment and Dependency Management

**Key Points**

- **Virtual environments** (`venv`, `conda`) isolate project dependencies, preventing version conflicts between projects requiring different library versions.
- **`requirements.txt` / `pyproject.toml`** pin dependency versions for reproducibility — critical when a predictive maintenance model's numerical results must be reproducible across development and production environments.

```bash
python -m venv pm_env
source pm_env/bin/activate  # Linux/macOS
pip install numpy pandas scikit-learn torch matplotlib
pip freeze > requirements.txt
```

### Data Visualization

```python
import matplotlib.pyplot as plt

fig, axes = plt.subplots(2, 1, figsize=(10, 6), sharex=True)
axes[0].plot(df.index, df["vibration_rms"], label="Vibration RMS")
axes[0].plot(df.index, df["vibration_rolling_mean"], label="Rolling Mean", linestyle="--")
axes[0].legend()
axes[0].set_ylabel("Vibration (mm/s)")

axes[1].scatter(alerts.index, alerts["vibration_rms"], color="red", label="Anomaly Flags")
axes[1].legend()
plt.tight_layout()
plt.savefig("vibration_monitoring.png")
```

### Vectorization vs. Loops: Performance Considerations

**Key Points**

Pure Python loops over large sensor datasets are typically far slower than vectorized NumPy/pandas operations because vectorized operations execute compiled, optimized code rather than interpreted Python bytecode per element.

```python
# Slow: explicit Python loop
result = []
for v in vibration_array:
    result.append(v ** 2 if v > threshold else 0)

# Fast: vectorized NumPy equivalent
result = np.where(vibration_array > threshold, vibration_array ** 2, 0)
```

[Inference] The performance gap between explicit Python loops and vectorized NumPy operations generally widens with array size, though the exact speedup factor depends on the specific operation, array size, and hardware, so profiling the actual workload is advisable rather than assuming a fixed multiplier.

### Common Pitfalls

- **Chained indexing warnings in pandas** (`df[df.a > 0]['b'] = 1`): this pattern can silently fail to modify the original DataFrame due to pandas' copy-vs-view ambiguity; use `.loc[df.a > 0, 'b'] = 1` instead.
- **Data leakage from improper train/test splitting in time-series data**: randomly shuffling time-series sensor data before splitting can leak future information into training; time-based splits (train on earlier time period, test on later) are required for realistic predictive maintenance evaluation.
- **Mutable default arguments**: using a mutable object (e.g., a list) as a Python function's default argument creates a shared state bug across calls, since default arguments are evaluated once at function definition time, not per call.
- **Ignoring `NaN` propagation**: missing sensor readings (`NaN`) silently propagate through arithmetic operations and can invalidate rolling statistics or model inputs if not explicitly handled via imputation, interpolation, or masking.
- **Not setting random seeds**: omitting `random_state`/seed parameters across NumPy, scikit-learn, and PyTorch leads to non-reproducible experiment results, complicating debugging and comparison across model iterations.

**Related Topics**

- Data Cleaning and Preprocessing Techniques
- Feature Engineering for Time-Series Sensor Data
- SQL and Database Fundamentals for Data Pipelines
- Version Control and Experiment Tracking (Git, MLflow)
- Model Deployment and Serving (ONNX, Docker, REST APIs)
- Exploratory Data Analysis and Statistical Visualization