## NumPy and Vectorized Computation


### Overview

NumPy is the foundational numerical computing library in the Python data science ecosystem, providing the `ndarray` object and a suite of vectorized operations that execute compiled, contiguous-memory computations instead of interpreted per-element Python loops. Nearly every higher-level library used in predictive maintenance pipelines — pandas, scikit-learn, PyTorch, TensorFlow — is built on or interoperates directly with NumPy arrays, making it the substrate for efficient sensor-data processing at scale.

### The ndarray Object

**Key Points**

A NumPy array (`ndarray`) is a fixed-type, multi-dimensional, contiguous block of memory with associated shape and dtype metadata, distinguishing it fundamentally from a Python `list`, which stores references to arbitrary objects scattered in memory.

```python
import numpy as np

# 1D array: single sensor time series
vibration = np.array([2.1, 2.3, 5.8, 2.4, 2.2], dtype=np.float64)

# 2D array: (num_samples, num_sensors) matrix
sensor_matrix = np.array([
    [78.4, 2.31, 101.3],
    [78.6, 2.35, 101.2],
    [80.1, 2.90, 100.9]
])

print(vibration.shape)      # (5,)
print(sensor_matrix.shape)  # (3, 3)
print(sensor_matrix.dtype)  # float64
print(sensor_matrix.ndim)   # 2
```

**Key Attributes**

| Attribute | Description |
| --- | --- |
| `.shape` | Tuple of array dimensions |
| `.dtype` | Data type of elements (e.g., `float32`, `int64`) |
| `.ndim` | Number of dimensions |
| `.size` | Total number of elements |
| `.strides` | Byte steps to move along each dimension in memory |

[Fact] NumPy arrays enforce a single, fixed dtype for all elements, which is a documented design choice that enables the contiguous memory layout responsible for NumPy's performance advantage over heterogeneous Python lists.

### Array Creation Methods

```python
zeros = np.zeros((100, 4))              # pre-allocate buffer for 100 samples, 4 sensors
ones = np.ones((10,))
identity = np.eye(4)                    # identity matrix, useful in linear algebra ops
range_arr = np.arange(0, 100, 5)        # like Python range, but returns an array
linspace_arr = np.linspace(0, 10, 50)   # 50 evenly spaced points, common for simulated signal axes
random_noise = np.random.normal(0, 1, size=(1000,))  # simulated Gaussian sensor noise
```

### Vectorization: The Core Performance Principle

**Vectorization** replaces explicit element-wise Python loops with array-level operations implemented in compiled C code, eliminating Python interpreter overhead per element.

```python
n = 1_000_000
a = np.random.normal(100, 5, size=n)  # simulated temperature readings
b = np.random.normal(2, 0.5, size=n)  # simulated vibration readings

# Slow: explicit loop
result_loop = np.empty(n)
for i in range(n):
    result_loop[i] = a[i] * 1.8 + 32 if b[i] > 2.5 else a[i]

# Fast: vectorized equivalent
result_vec = np.where(b > 2.5, a * 1.8 + 32, a)
```

[Inference] The vectorized form is generally substantially faster than the explicit loop for large arrays because it avoids per-element Python bytecode dispatch, though the exact speedup factor depends on array size, data types, and the specific operations involved, so benchmarking the actual workload with a tool such as `timeit` is advisable rather than assuming a fixed multiplier.

### Broadcasting Rules

Broadcasting allows NumPy to perform element-wise operations on arrays of different (but compatible) shapes without explicitly replicating data in memory.

**Broadcasting Rules** (comparing shapes from the trailing dimension backward):

1. If dimensions differ in number, prepend 1s to the smaller shape.
2. Two dimensions are compatible if they are equal, or one of them is 1.
3. Arrays are broadcast to the shape with the maximum size along each dimension.

**Example**

```python
# sensor_matrix shape: (3, 3) — 3 samples, 3 sensors
# sensor_means shape: (3,) — mean per sensor

sensor_means = sensor_matrix.mean(axis=0)  # shape (3,)
normalized = sensor_matrix - sensor_means   # (3,3) broadcasts against (3,) -> (3,3)

# Per-sample scaling (different broadcasting axis)
sample_scale = np.array([[1.0], [1.05], [0.98]])  # shape (3,1)
scaled = sensor_matrix * sample_scale               # (3,3) * (3,1) -> (3,3)
```

Below is an SVG diagram illustrating broadcasting a (3,) vector against a (3,3) matrix:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 220">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Broadcasting: (3,3) minus (3,) (svg_diagram)</text>
<g transform="translate(30,40)">
<rect x="0" y="0" width="120" height="120" fill="none" stroke="#4a90d9" stroke-width="2" />
<line x1="0" y1="40" x2="120" y2="40" stroke="#4a90d9" />
<line x1="0" y1="80" x2="120" y2="80" stroke="#4a90d9" />
<line x1="40" y1="0" x2="40" y2="120" stroke="#4a90d9" />
<line x1="80" y1="0" x2="80" y2="120" stroke="#4a90d9" />
<text x="35" y="145" font-family="sans-serif" font-size="11">Matrix (3,3)</text>
</g>
<text x="175" y="100" font-family="sans-serif" font-size="20">−</text>
<g transform="translate(210,40)">
<rect x="0" y="0" width="120" height="40" fill="#e08a2f" fill-opacity="0.3" stroke="#e08a2f" stroke-width="2" />
<line x1="40" y1="0" x2="40" y2="40" stroke="#e08a2f" />
<line x1="80" y1="0" x2="80" y2="40" stroke="#e08a2f" />
<text x="220" y="65" font-family="sans-serif" font-size="11">Vector (3,) — broadcast down rows</text>
</g>
<text x="380" y="100" font-family="sans-serif" font-size="20">=</text>
<g transform="translate(410,40)">
<rect x="0" y="0" width="40" height="120" fill="#27ae60" fill-opacity="0.2" stroke="#27ae60" stroke-width="2" />
<text x="0" y="150" font-family="sans-serif" font-size="10">Result</text>
</g>
</svg>

### Indexing, Slicing, and Boolean Masking

```python
# Basic slicing (returns a VIEW, not a copy)
first_ten = vibration[:10]

# Boolean masking: select all readings above a threshold
high_vibration = vibration[vibration > 3.0]

# Fancy indexing (returns a COPY)
selected_indices = vibration[[0, 2, 4]]

# Multi-dimensional slicing
sensor_2_all_samples = sensor_matrix[:, 1]        # all rows, column index 1
first_5_samples = sensor_matrix[:5, :]            # first 5 rows, all columns

# Combined boolean + column selection: rows where vibration exceeds threshold, temperature column only
anomalous_temps = sensor_matrix[sensor_matrix[:, 1] > 2.5, 0]
```

[Fact] Basic slicing in NumPy returns a view into the original array's memory rather than a copy, which is a documented behavior meaning modifications to a sliced view will affect the original array — a common and well-known source of subtle bugs if not accounted for explicitly.

### Aggregation and Axis Operations

```python
sensor_matrix.mean()          # scalar: overall mean across all elements
sensor_matrix.mean(axis=0)    # shape (3,): mean per sensor (column-wise)
sensor_matrix.mean(axis=1)    # shape (3,): mean per sample (row-wise)

sensor_matrix.std(axis=0)     # per-sensor standard deviation
sensor_matrix.max(axis=0)     # per-sensor maximum
np.argmax(sensor_matrix, axis=0)  # index of max value per sensor column
```

**Axis Convention**: `axis=0` collapses rows (operating down columns, one result per column); `axis=1` collapses columns (operating across rows, one result per row). This convention is a frequent source of confusion and should be verified against the intended aggregation direction (e.g., "mean vibration per sensor across all samples" is `axis=0`, while "mean of all sensors within a single sample" is `axis=1`).

### Linear Algebra Operations

```python
A = np.array([[2, 1], [1, 3]])
b = np.array([5, 10])

# Solving Ax = b (preferred over explicit inversion for numerical stability)
x = np.linalg.solve(A, b)

# Eigendecomposition (e.g., for PCA on a sensor covariance matrix)
eigenvalues, eigenvectors = np.linalg.eig(A)

# Matrix multiplication
C = A @ A.T  # equivalent to np.matmul(A, A.T)

# Singular Value Decomposition
U, S, Vt = np.linalg.svd(sensor_matrix, full_matrices=False)
```

[Fact] `np.linalg.solve` is documented to use LU decomposition internally and is the recommended approach over computing `np.linalg.inv(A) @ b` explicitly, since the latter is both slower and less numerically stable for solving linear systems.

### Structured and Record Arrays for Sensor Metadata

```python
# Structured array combining heterogeneous sensor fields
dtype = np.dtype([
    ("timestamp", "datetime64[s]"),
    ("temperature", "f4"),
    ("vibration_rms", "f4"),
    ("fault_flag", "bool")
])
records = np.array([
    ("2026-09-26T08:00:00", 78.4, 2.31, False),
    ("2026-09-26T08:01:00", 92.1, 5.80, True)
], dtype=dtype)

fault_events = records[records["fault_flag"]]
```

### Universal Functions (ufuncs) and Custom Vectorization

```python
# Built-in ufuncs apply element-wise with broadcasting automatically
squared = np.square(vibration)
sqrt_vals = np.sqrt(vibration)
exp_decay = np.exp(-0.1 * np.arange(100))  # simulated exponential decay signal

# np.vectorize wraps a scalar Python function for array input
# (convenience wrapper; does not itself provide the performance benefit of true vectorization)
def custom_threshold(x, low, high):
    return "critical" if x > high else "warning" if x > low else "normal"

vectorized_fn = np.vectorize(custom_threshold)
statuses = vectorized_fn(vibration, 2.5, 4.0)
```

[Inference] Because `np.vectorize` internally applies the wrapped Python function element-by-element in a loop rather than executing compiled code across the whole array, it is generally not expected to provide the same performance benefit as a true vectorized ufunc expression, and is better understood as a convenience/broadcasting wrapper than a performance optimization.

Below is a Mermaid diagram (fenced per specification) illustrating a vectorized preprocessing pipeline for streaming sensor data:

```mermaid
flowchart TD
    A[Raw Sensor Array: shape n_samples x n_sensors] --> B[Vectorized Z-score Normalization]
    B --> C[Boolean Mask: Identify Out-of-Range Readings]
    C --> D[np.where: Replace or Flag Anomalies]
    D --> E[Broadcasting: Apply Per-Sensor Calibration Factors]
    E --> F[np.linalg: Compute Covariance / PCA Projection]
    F --> G[Vectorized Feature Matrix Ready for Model Input]
```

### Memory Layout: Views vs. Copies

```python
arr = np.arange(10)
view = arr[2:5]         # view: shares memory with arr
copy = arr[2:5].copy()  # explicit copy: independent memory

view[0] = 999
print(arr)  # arr is modified: [0, 1, 999, 3, 4, ...]

copy[0] = -1
print(arr)  # arr is unaffected
```

**C-contiguous vs. Fortran-contiguous Memory Order**

```python
c_order = np.array([[1, 2], [3, 4]], order="C")  # row-major (default)
f_order = np.array([[1, 2], [3, 4]], order="F")  # column-major

print(c_order.flags['C_CONTIGUOUS'])  # True
```

[Unverified] Whether choosing Fortran-contiguous memory order provides a measurable performance benefit for a specific predictive maintenance workload depends on the access pattern (row-wise vs. column-wise operations) and the specific downstream library used, and is best confirmed via profiling rather than assumed.

### Common Pitfalls

- **Confusing views and copies**: modifying a sliced view unintentionally alters the original array; use `.copy()` explicitly when independent data is required, particularly when passing slices of a shared sensor buffer to different processing stages.
- **Silent dtype upcasting/downcasting**: mixing integer and float arrays, or assigning a float into an integer array, causes implicit and sometimes surprising dtype conversions (e.g., truncation) that can silently corrupt sensor threshold comparisons.
- **Using Python loops where vectorized alternatives exist**: iterating element-by-element over NumPy arrays discards the primary performance benefit of using NumPy at all.
- **Axis confusion in aggregation functions**: misremembering whether `axis=0` or `axis=1` collapses the intended dimension is a frequent source of incorrect per-sensor vs. per-sample statistics.
- **Broadcasting shape mismatches**: attempting to broadcast incompatible shapes raises a `ValueError`; shapes must align according to NumPy's broadcasting rules, and unintended broadcasting (rather than an explicit error) can occasionally produce silently incorrect results when shapes happen to be compatible but not semantically aligned.

**Related Topics**

- Python Programming for Data Science
- Linear Algebra for Machine Learning
- Pandas for Time-Series Sensor Data
- Numerical Methods and Computational Stability
- Feature Engineering for Predictive Maintenance
- Performance Profiling and Optimization in Python