## Working with Time Series Data Structures


### Overview

Time series data structures organize observations indexed by time, capturing the temporal ordering and spacing that distinguishes sensor streams from ordinary tabular data. Predictive maintenance systems depend fundamentally on correctly structured time series: irregular sampling, missing intervals, multiple overlapping frequencies, and timezone handling all directly affect the validity of downstream features like rolling statistics and lag variables used to predict equipment failure.

### Core Time Series Concepts

**Key Points**

- **Timestamp**: a specific point in time associated with an observation.
- **Frequency**: the regular interval between observations (e.g., every 1 second, every 5 minutes), when sampling is regular.
- **Irregular time series**: observations occurring at non-uniform intervals, common in event-driven sensor logging (e.g., a sensor that only reports when a value changes beyond a threshold).
- **Multivariate time series**: multiple time-aligned variables observed together (e.g., temperature, vibration, and pressure sampled from the same machine).
- **Panel/longitudinal data**: multiple time series identified by an entity key (e.g., readings from many machines, each its own time series over the same or overlapping periods).

### Representing Time Series in Python

```python
import pandas as pd
import numpy as np

# DatetimeIndex: the standard structure for time-indexed pandas data
dates = pd.date_range(start="2026-09-01", periods=1000, freq="1min")
vibration = pd.Series(np.random.normal(2.5, 0.3, size=1000), index=dates, name="vibration_rms")

print(vibration.index.freq)  # <Minute>
```

**Multivariate Time Series as a DataFrame**

```python
df = pd.DataFrame({
    "temperature": np.random.normal(80, 2, size=1000),
    "vibration_rms": np.random.normal(2.5, 0.3, size=1000),
    "pressure": np.random.normal(101, 0.5, size=1000)
}, index=dates)
```

**Panel Data: Multiple Machines**

```python
# MultiIndex combining machine identifier and timestamp
machines = ["M1", "M2", "M3"]
panel_index = pd.MultiIndex.from_product([machines, dates], names=["machine_id", "timestamp"])
panel_df = pd.DataFrame(
    np.random.normal(2.5, 0.3, size=len(panel_index)),
    index=panel_index,
    columns=["vibration_rms"]
)

# Access a single machine's series
m1_series = panel_df.loc["M1"]
```

### Handling Irregular Sampling

Real sensor systems frequently produce irregular timestamps due to network delays, event-triggered reporting, or buffering.

```python
# Detect gaps in expected regular sampling
expected_freq = pd.Timedelta("1min")
gaps = df.index.to_series().diff() > expected_freq * 1.5
irregular_points = df[gaps]

# Reindex to a strictly regular frequency, introducing NaN for missing timestamps
regular_index = pd.date_range(df.index.min(), df.index.max(), freq="1min")
df_regularized = df.reindex(regular_index)

# Resample: aggregates irregular data into fixed regular bins (more robust than reindex alone)
df_resampled = df.resample("1min").mean()
```

[Fact] `resample` is documented as a time-based groupby-then-aggregate operation that bins observations into fixed intervals regardless of original sampling irregularity, whereas `reindex` only aligns existing timestamps to a new index and introduces missing values wherever no exact match exists — a documented distinction that determines which is appropriate for irregular versus already-regular source data.

### Handling Missing Timestamps and Gaps

```python
# Forward-fill: appropriate for slowly-changing quantities over short gaps
df["temperature"] = df["temperature"].ffill(limit=5)

# Linear interpolation: appropriate for continuous physical quantities
df["pressure"] = df["pressure"].interpolate(method="time")

# Explicit gap flagging (important: don't silently mask sensor dropout)
df["is_imputed"] = df["temperature"].isna()
df["temperature_filled"] = df["temperature"].interpolate(method="time")
```

[Inference] Explicitly tracking which values were imputed (via a boolean flag column) is generally considered good practice for predictive maintenance pipelines because silently filling gaps can mask sensor dropout events that are themselves diagnostically meaningful (a sensor going offline may itself be a symptom of equipment or wiring failure), though the appropriate imputation strategy still depends on the specific sensor and gap duration.

### Windowing Operations

Windowing computes statistics over a sliding or expanding subset of the time series — the primary mechanism for engineering features that capture trend and variability rather than instantaneous values.

```python
# Fixed-size rolling window (row count based)
df["vib_roll_mean_20"] = df["vibration_rms"].rolling(window=20).mean()

# Time-based rolling window (duration based, robust to irregular sampling)
df["vib_roll_mean_1h"] = df["vibration_rms"].rolling("1h").mean()

# Expanding window: statistics from the start of the series to the current point
df["vib_expanding_max"] = df["vibration_rms"].expanding().max()

# Exponentially weighted window: recent observations weighted more heavily
df["vib_ewm"] = df["vibration_rms"].ewm(halflife="30min", times=df.index).mean()
```

Below is an SVG diagram illustrating fixed vs. time-based rolling windows on irregularly spaced data:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 220">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Fixed vs. Time-Based Windows (svg_diagram)</text>
<line x1="30" y1="90" x2="430" y2="90" stroke="#333" stroke-width="1" />
<circle cx="50" cy="90" r="4" fill="#4a90d9" />
<circle cx="90" cy="90" r="4" fill="#4a90d9" />
<circle cx="110" cy="90" r="4" fill="#4a90d9" />
<circle cx="200" cy="90" r="4" fill="#4a90d9" />
<circle cx="380" cy="90" r="4" fill="#4a90d9" />
<text x="20" y="75" font-family="sans-serif" font-size="9">irregular timestamps</text>
<rect x="30" y="70" width="180" height="40" fill="#e08a2f" fill-opacity="0.15" stroke="#e08a2f" stroke-dasharray="3,3" />
<text x="35" y="130" font-family="sans-serif" font-size="9" fill="#c0691a">time-based window: fixed duration, variable point count</text>
<line x1="30" y1="170" x2="430" y2="170" stroke="#333" stroke-width="1" />
<circle cx="50" cy="170" r="4" fill="#27ae60" />
<circle cx="90" cy="170" r="4" fill="#27ae60" />
<circle cx="150" cy="170" r="4" fill="#27ae60" />
<circle cx="230" cy="170" r="4" fill="#27ae60" />
<circle cx="380" cy="170" r="4" fill="#27ae60" />
<rect x="30" y="150" width="200" height="40" fill="#27ae60" fill-opacity="0.15" stroke="#27ae60" stroke-dasharray="3,3" />
<text x="35" y="210" font-family="sans-serif" font-size="9" fill="#1e8449">fixed-count window: variable duration, fixed point count</text>
</svg>

### Lag Features and Shifting

```python
# Lag features: value N steps in the past, essential for supervised sequence framing
for lag in [1, 5, 10, 60]:
    df[f"vibration_lag_{lag}"] = df["vibration_rms"].shift(lag)

# Lead features: for constructing forward-looking labels (e.g., "will fail in next 24h")
df["future_fault_24h"] = df["fault_flag"].shift(-1440).rolling(1440).max()  # assuming 1-min frequency

# First-order and higher-order differencing
df["vib_diff_1"] = df["vibration_rms"].diff(1)
df["vib_diff_2"] = df["vibration_rms"].diff(2)
```

### Time Zone Handling

```python
# Localize a naive timestamp to a specific timezone
df.index = df.index.tz_localize("Asia/Manila")

# Convert to UTC for consistent storage/comparison across sensor sources
df.index = df.index.tz_convert("UTC")

# Reading data from sources with mixed timezone awareness requires explicit handling
raw_ts = pd.to_datetime(df["raw_timestamp_str"], utc=True)
```

[Fact] Mixing timezone-naive and timezone-aware `datetime` objects in pandas is documented to raise a `TypeError` on comparison or arithmetic operations, which is a deliberate design choice preventing silent misalignment between sensor sources logged in different timezones.

### Reshaping Between Wide and Long Formats

```python
# Long format: (timestamp, sensor_id, value) — flexible for varying numbers of sensors
long_df = pd.DataFrame({
    "timestamp": [...],
    "sensor_id": [...],
    "value": [...]
})

# Wide format: one column per sensor — required as direct model input for most ML libraries
wide_df = long_df.pivot_table(index="timestamp", columns="sensor_id", values="value")

# Melt wide back to long, e.g., for uniform storage or plotting
long_again = wide_df.reset_index().melt(id_vars="timestamp", var_name="sensor_id", value_name="value")
```

### Sequence Windowing for Deep Learning Models

Sequence models (LSTM, 1D-CNN, Transformer) require input reshaped into fixed-length overlapping windows rather than a flat time-indexed table.

```python
import numpy as np

def create_sequences(data: np.ndarray, window_size: int, horizon: int = 1):
    """Convert a 2D array (timesteps, features) into overlapping (X, y) sequence pairs."""
    X, y = [], []
    for i in range(len(data) - window_size - horizon + 1):
        X.append(data[i : i + window_size])
        y.append(data[i + window_size : i + window_size + horizon])
    return np.array(X), np.array(y)

sensor_array = df[["temperature", "vibration_rms", "pressure"]].values
X, y = create_sequences(sensor_array, window_size=60, horizon=10)
# X.shape: (num_sequences, 60, 3) — matches PyTorch/TensorFlow expected (batch, seq_len, features) input
```

Below is a Mermaid diagram (fenced per specification) illustrating the transformation from raw time series to model-ready sequences:

```mermaid
flowchart TD
    A[Raw Irregular Sensor Log] --> B[Resample to Regular Frequency]
    B --> C[Handle Missing Values: interpolate + flag imputed]
    C --> D[Feature Engineering: rolling stats, lags, diffs]
    D --> E[Sliding Window Sequence Generation]
    E --> F[Shape: batch x window_size x n_features]
    F --> G[Train/Test Split: chronological, no shuffling]
    G --> H[Model Input: LSTM / CNN / Transformer]
```

### Train/Test Splitting for Time Series

```python
# Chronological split: NEVER randomly shuffle time series before splitting
split_point = int(len(df) * 0.8)
train_df = df.iloc[:split_point]
test_df = df.iloc[split_point:]

# Time-series cross-validation: expanding or rolling origin
from sklearn.model_selection import TimeSeriesSplit

tscv = TimeSeriesSplit(n_splits=5)
for train_idx, test_idx in tscv.split(df):
    train_fold, test_fold = df.iloc[train_idx], df.iloc[test_idx]
```

[Fact] `sklearn.model_selection.TimeSeriesSplit` is documented to produce successive train/test folds where each test fold occurs strictly after its corresponding training fold in time order, which is the standard cross-validation scheme for avoiding temporal data leakage that a standard random k-fold split would introduce.

### Common Pitfalls

- **Random shuffling before splitting**: applying a standard random train/test split to time series data allows future information to leak into training, producing unrealistically optimistic validation performance that will not generalize to true forward-in-time deployment.
- **Silent gap-filling masking sensor failures**: aggressively imputing missing timestamps without flagging them can hide genuine sensor dropout events that carry diagnostic significance in their own right.
- **Fixed-count windows on irregular data**: using a row-count-based rolling window (rather than time-based) on irregularly sampled data means the effective time span covered by the window varies, subtly distorting engineered features' meaning across the dataset.
- **Timezone mismatches across sensor sources**: combining timestamps from systems in different timezones (or one naive, one aware) without explicit conversion causes silent misalignment in joins and windowed calculations.
- **Look-ahead leakage in label construction**: constructing a "time to failure" or "fault within N hours" label incorrectly (e.g., using `.shift()` in the wrong direction) can leak future information directly into a feature available at prediction time.
- **Ignoring multiple sampling frequencies in multivariate series**: different sensors may report at different native frequencies (e.g., vibration at 1kHz, temperature at 1Hz); naively merging without appropriate resampling can introduce spurious correlations from arbitrary alignment artifacts.

**Related Topics**

- Pandas for Data Manipulation
- Numerical Methods and Computational Stability
- Feature Engineering for Time-Series Sensor Data
- Signal Processing and Fourier Analysis for Condition Monitoring
- Recurrent Neural Networks and Sequence Modeling
- Time-Series Databases and Streaming Data Architectures