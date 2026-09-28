## Pandas for Data Manipulation


### Overview

Pandas is the standard Python library for structured, labeled data manipulation, built on top of NumPy and centered around the `DataFrame` and `Series` objects. For predictive maintenance workflows, pandas provides the tooling to load heterogeneous sensor logs, align irregular timestamps, engineer rolling and lagged features, and merge sensor readings with maintenance event records — the essential preprocessing layer between raw data acquisition and model training.

### Core Data Structures

**Key Points**

| Structure | Description | Analogy |
| --- | --- | --- |
| `Series` | 1D labeled array with an index | A single sensor's time series |
| `DataFrame` | 2D labeled table of columns (each a `Series`) sharing an index | A multi-sensor log table |
| `Index` | Immutable labeled axis (often a `DatetimeIndex` for time-series) | Row labels (e.g., timestamps) |

```python
import pandas as pd

# Series: single sensor stream
vibration = pd.Series([2.1, 2.3, 5.8, 2.4], name="vibration_rms")

# DataFrame: multi-sensor table
df = pd.DataFrame({
    "temperature": [78.4, 78.6, 80.1, 79.2],
    "vibration_rms": [2.31, 2.35, 5.80, 2.40],
    "pressure": [101.3, 101.2, 100.9, 101.1]
})
```

### Loading and Inspecting Data

```python
df = pd.read_csv("sensor_log.csv", parse_dates=["timestamp"])
df = pd.read_parquet("sensor_log.parquet")   # columnar format, efficient for large sensor archives
df = pd.read_sql("SELECT * FROM sensor_readings", connection)

df.head()          # first 5 rows
df.info()          # dtypes, non-null counts, memory usage
df.describe()       # summary statistics per numeric column
df.isnull().sum()  # missing value count per column
```

[Fact] `pd.read_parquet` reads the Apache Parquet columnar storage format, which is documented to typically offer smaller file sizes and faster read performance than CSV for large tabular datasets, making it a common choice for archived multi-sensor historical logs.

### Indexing and Selection

```python
df["temperature"]                 # column selection -> Series
df[["temperature", "pressure"]]   # multiple columns -> DataFrame

df.loc[0:5, "vibration_rms"]      # label-based row+column selection
df.iloc[0:5, 1]                   # position-based row+column selection

# Boolean filtering
high_temp = df[df["temperature"] > 85]

# Combined conditions require parentheses due to operator precedence
critical = df[(df["temperature"] > 85) & (df["vibration_rms"] > 4.0)]
```

[Fact] Combining boolean conditions in pandas requires the bitwise operators `&`, `|`, and `~` (not Python's `and`/`or`/`not`) along with explicit parentheses around each condition, which is a documented requirement stemming from how pandas overloads these operators for element-wise Series comparison.

### Setting a DatetimeIndex for Time-Series Operations

```python
df["timestamp"] = pd.to_datetime(df["timestamp"])
df = df.set_index("timestamp").sort_index()

# Slicing by date range becomes natural with a DatetimeIndex
morning_shift = df["2026-09-26 06:00":"2026-09-26 14:00"]
```

### Handling Missing Data

```python
df.isnull().sum()                          # count NaNs per column
df.dropna(subset=["vibration_rms"])         # drop rows missing critical sensor
df.fillna(method="ffill")                   # forward-fill last known reading
df["temperature"].interpolate(method="linear")  # linear interpolation for gaps
```

[Inference] Forward-filling is generally a reasonable default for slowly-varying physical quantities like temperature over short gaps, but for fast-changing signals such as vibration, forward-fill can mask a genuine anomaly that occurred during the gap; the appropriate missing-data strategy depends on the specific sensor's dynamics and the gap duration, and should be chosen deliberately rather than applied uniformly.

### Resampling and Time-Series Aggregation

```python
# Downsample high-frequency vibration data to 1-minute averages
df_1min = df.resample("1min").agg({
    "temperature": "mean",
    "vibration_rms": ["mean", "max", "std"],
    "pressure": "mean"
})

# Flatten resulting MultiIndex columns
df_1min.columns = ["_".join(col) for col in df_1min.columns]
```

**Rolling and Expanding Windows**

```python
# Rolling statistics: common predictive maintenance features
df["vib_roll_mean_20"] = df["vibration_rms"].rolling(window=20).mean()
df["vib_roll_std_20"] = df["vibration_rms"].rolling(window=20).std()

# Time-based rolling window (not just fixed row count)
df["temp_roll_max_1h"] = df["temperature"].rolling("1h").max()

# Expanding window: cumulative statistic from start of monitoring period
df["vib_expanding_mean"] = df["vibration_rms"].expanding().mean()

# Exponentially weighted moving average — weights recent readings more heavily
df["vib_ewm"] = df["vibration_rms"].ewm(span=10).mean()
```

Below is an SVG diagram illustrating rolling window feature computation over a vibration time series:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 220">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Rolling Window over Time Series (svg_diagram)</text>
<line x1="30" y1="180" x2="430" y2="180" stroke="#333" stroke-width="1" />
<polyline points="30,150 70,140 110,155 150,90 190,145 230,150 270,148 310,152 350,149 390,151 430,150" fill="none" stroke="#4a90d9" stroke-width="2" />
<rect x="70" y="60" width="120" height="130" fill="#e08a2f" fill-opacity="0.15" stroke="#e08a2f" stroke-dasharray="4,3" />
<text x="75" y="55" font-family="sans-serif" font-size="10" fill="#c0691a">window=20 (sliding)</text>
<circle cx="150" cy="90" r="4" fill="#c0392b" />
<text x="140" y="80" font-family="sans-serif" font-size="9" fill="#c0392b">spike inside window</text>
<text x="220" y="200" font-family="sans-serif" font-size="10">rolling_mean, rolling_std computed per window position</text>
</svg>

### Merging and Joining Sensor Data

```python
# Standard join on exact key match
merged = pd.merge(sensor_df, metadata_df, on="machine_id", how="left")

# Time-aligned merge: join sensor readings with nearest maintenance event
aligned = pd.merge_asof(
    sensor_df.sort_values("timestamp"),
    maintenance_events.sort_values("event_time"),
    left_on="timestamp",
    right_on="event_time",
    direction="backward",
    tolerance=pd.Timedelta("1h")
)

# Concatenating multiple sensor logs (e.g., from different machines)
combined = pd.concat([machine_1_df, machine_2_df], keys=["machine_1", "machine_2"])
```

[Fact] `pd.merge_asof` is documented as specifically designed for merging on nearest-key matches in ordered (typically time-series) data rather than exact key equality, making it the standard tool for aligning irregularly timestamped maintenance events with a regularly sampled sensor stream.

### GroupBy: Split-Apply-Combine

```python
# Per-machine aggregate statistics
machine_stats = df.groupby("machine_id").agg({
    "vibration_rms": ["mean", "max", "std"],
    "temperature": "mean"
})

# Group by machine and resampled time period simultaneously
per_machine_hourly = df.groupby("machine_id").resample("1h").mean()

# Custom aggregation function
def range_stat(series):
    return series.max() - series.min()

df.groupby("machine_id")["vibration_rms"].agg(range_stat)
```

Below is a Mermaid diagram (fenced per specification) illustrating the split-apply-combine pattern applied to multi-machine sensor data:

```mermaid
flowchart TD
    A[Multi-Machine Sensor DataFrame] --> B[Split: groupby machine_id]
    B --> C1[Machine 1 Subset]
    B --> C2[Machine 2 Subset]
    B --> C3[Machine N Subset]
    C1 --> D1[Apply: compute rolling stats, aggregate]
    C2 --> D2[Apply: compute rolling stats, aggregate]
    C3 --> D3[Apply: compute rolling stats, aggregate]
    D1 --> E[Combine: concatenated result DataFrame]
    D2 --> E
    D3 --> E
```

### Feature Engineering for Predictive Maintenance

```python
# Lag features for supervised sequence modeling
for lag in [1, 5, 10, 30]:
    df[f"vibration_lag_{lag}"] = df["vibration_rms"].shift(lag)

# Rate of change (first difference)
df["temp_delta"] = df["temperature"].diff()

# Time since last maintenance event (requires a maintenance timestamp column)
df["time_since_maintenance"] = (df.index - df["last_maintenance"]).dt.total_seconds() / 3600

# Binary threshold-crossing indicator
df["over_threshold"] = (df["vibration_rms"] > 4.0).astype(int)

# Cumulative count of threshold crossings — degradation accumulation proxy
df["cumulative_alerts"] = df["over_threshold"].cumsum()
```

### Pivoting and Reshaping

```python
# Wide format: one column per sensor, useful for model input matrices
wide = df.pivot_table(index="timestamp", columns="sensor_id", values="reading")

# Long format: melt back to (timestamp, sensor_id, reading) rows, useful for plotting/analysis
long = wide.reset_index().melt(id_vars="timestamp", var_name="sensor_id", value_name="reading")
```

### Performance Considerations

```python
# Avoid iterating row-by-row (slow); prefer vectorized operations
df["combined_score"] = df["temperature"] * 0.3 + df["vibration_rms"] * 0.7  # fast

# Anti-pattern: explicit row iteration
# for idx, row in df.iterrows():  # slow, generally discouraged for large DataFrames
#     df.loc[idx, "combined_score"] = row["temperature"] * 0.3 + row["vibration_rms"] * 0.7

# Categorical dtype reduces memory for repeated string values (e.g., machine_id, fault_type)
df["machine_id"] = df["machine_id"].astype("category")
```

[Inference] Row-wise iteration via `.iterrows()` is generally understood to be substantially slower than vectorized column operations for large DataFrames because it falls back to Python-level iteration overhead per row, though the practical impact scales with DataFrame size and the complexity of the per-row computation.

### Common Pitfalls

- **Chained indexing (`SettingWithCopyWarning`)**: `df[df.a > 0]['b'] = 1` may operate on a temporary copy rather than the original DataFrame, silently failing to persist the change; use `.loc[df.a > 0, 'b'] = 1` instead.
- **Implicit type coercion on missing data**: a numeric column containing any `NaN` is automatically upcast to `float64`, even if all non-missing values are integers, which can silently break downstream integer-dependent logic (e.g., fault-count columns).
- **Misaligned indices during arithmetic**: operations between two Series/DataFrames align on index labels automatically; mismatched or duplicate indices between sensor sources can silently introduce `NaN` values or unexpected row multiplication rather than raising an error.
- **Time-series data leakage from improper splitting**: shuffling rows before a train/test split destroys temporal order, allowing future sensor readings to leak into training data; a chronological split is required for realistic predictive maintenance model evaluation.
- **Overlooking timezone-naive vs. timezone-aware timestamps**: merging sensor logs recorded in different timezones (or one naive, one aware) without explicit conversion can silently misalign events by hours.

**Related Topics**

- Python Programming for Data Science
- NumPy and Vectorized Computation
- Feature Engineering for Time-Series Sensor Data
- SQL and Database Fundamentals for Data Pipelines
- Data Cleaning and Preprocessing Techniques
- Exploratory Data Analysis and Statistical Visualization