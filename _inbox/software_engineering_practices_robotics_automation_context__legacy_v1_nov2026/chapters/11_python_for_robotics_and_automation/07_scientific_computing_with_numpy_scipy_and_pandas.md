## Scientific Computing with NumPy, SciPy, and Pandas


### Overview

The **scientific Python stack** is a layered set of libraries that make Python a practical language for numerical work:

- **NumPy** provides the N-dimensional array (`ndarray`), vectorized arithmetic, broadcasting, linear algebra basics, and random number generation. Nearly every other numerical library builds on it.
- **SciPy** builds on NumPy with domain algorithms: optimization, interpolation, signal processing, sparse and dense linear algebra, statistics, spatial data structures, rotations, integration, and ODE solvers. Most of its heavy lifting runs in compiled C, C++, Fortran, and Cython code.
- **Pandas** provides labeled, tabular data structures (`Series`, `DataFrame`) with time-series handling, group-by aggregation, joins, and I/O for CSV, Parquet, and JSON. It is the standard tool for log analysis and experiment data.

In robotics and automation these libraries cover kinematics and transform math, filtering and state estimation, trajectory generation and interpolation, sensor calibration by least squares, signal conditioning (encoders, IMUs, force sensors), point-cloud and spatial queries, and analysis of logged experiments and rosbag exports.

**Key Points**

- The performance model is **vectorization**: push loops into compiled library code operating on whole arrays. A Python-level loop over millions of elements is typically orders of magnitude slower than the equivalent array expression, although the gain depends on array size, operation, and hardware.
- NumPy arrays are **typed, contiguous (usually), strided memory blocks**. Understanding `dtype`, shape, strides, views, and copies explains most performance and correctness surprises.
- Floating-point arithmetic is approximate. Compare with tolerances, choose algorithms for numerical stability, and prefer solvers over explicit matrix inverses.
- These libraries are **not hard real-time**. Allocation, garbage collection, and BLAS threading introduce latency variance, so keep deadline-critical control loops in compiled code and use the stack for design, offline analysis, calibration, and non-critical processing.
- API details, defaults, and deprecations change between releases (NumPy 2.x changed several behaviors, for example type promotion rules and removed aliases). Pin versions and verify against the documentation for your installed release.

### Stack Architecture

```mermaid
flowchart TD
    APP[Robotics application: calibration, estimation, analysis] --> PD[Pandas: labeled tables, time series]
    APP --> SP[SciPy: optimize, signal, interpolate, spatial, linalg, stats]
    APP --> NP[NumPy: ndarray, ufuncs, broadcasting, linalg, random]
    PD --> NP
    SP --> NP
    NP --> BLAS[BLAS / LAPACK: OpenBLAS, MKL, Accelerate]
    NP --> C[Compiled C loops, SIMD dispatch]
    SP --> FORT[Compiled C / C++ / Fortran libraries]
    NP --> MEM[Contiguous typed memory buffers]
    MEM --> INTEROP[Buffer protocol, DLPack: PyTorch, OpenCV, pybind11 / nanobind]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 260" width="660" height="260" font-family="monospace" font-size="12">
<text x="330" y="20" text-anchor="middle" font-weight="bold">ndarray Memory Layout (svg_diagram)</text>
<rect x="20" y="45" width="180" height="70" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="110" y="68" text-anchor="middle">ndarray object</text>
<text x="110" y="86" text-anchor="middle">shape (3, 2), dtype f8</text>
<text x="110" y="104" text-anchor="middle">strides (16, 8)</text>
<line x1="200" y1="80" x2="260" y2="80" stroke="#111" />
<rect x="260" y="60" width="50" height="40" fill="#dcfce7" stroke="#166534" />
<rect x="310" y="60" width="50" height="40" fill="#dcfce7" stroke="#166534" />
<rect x="360" y="60" width="50" height="40" fill="#fef3c7" stroke="#92400e" />
<rect x="410" y="60" width="50" height="40" fill="#fef3c7" stroke="#92400e" />
<rect x="460" y="60" width="50" height="40" fill="#fce7f3" stroke="#9d174d" />
<rect x="510" y="60" width="50" height="40" fill="#fce7f3" stroke="#9d174d" />
<text x="285" y="85" text-anchor="middle">a00</text>
<text x="335" y="85" text-anchor="middle">a01</text>
<text x="385" y="85" text-anchor="middle">a10</text>
<text x="435" y="85" text-anchor="middle">a11</text>
<text x="485" y="85" text-anchor="middle">a20</text>
<text x="535" y="85" text-anchor="middle">a21</text>
<text x="410" y="130" text-anchor="middle">one contiguous buffer, 8 bytes per element (row-major / C order)</text>
<text x="110" y="170" text-anchor="middle">Transpose a.T</text>
<text x="110" y="188" text-anchor="middle">shape (2, 3), strides (8, 16)</text>
<text x="110" y="206" text-anchor="middle">same buffer, new view</text>
<text x="410" y="190" text-anchor="middle">address = base + i * stride0 + j * stride1</text>
<text x="410" y="210" text-anchor="middle">views share memory; fancy indexing copies</text>
</svg>

### NumPy Fundamentals

#### Creating arrays and choosing dtypes

```python
import numpy as np

a = np.array([1.0, 2.0, 3.0])                 # float64 by default for Python floats
z = np.zeros((6, 6))                          # 6x6 float64
i = np.eye(3)                                 # identity
t = np.linspace(0.0, 2.0, 201)                # 201 samples, endpoints included
r = np.arange(0, 10, 0.5)                     # half-open interval; float steps can accumulate error
f32 = np.asarray(a, dtype=np.float32)         # cast (copies if dtype differs)
rng = np.random.default_rng(seed=42)          # modern Generator API
noise = rng.normal(0.0, 0.01, size=(1000, 3))

print(a.dtype, a.shape, a.ndim, a.size, a.nbytes, a.strides)
```

| dtype | Typical use in robotics |
| --- | --- |
| `float64` | Default for kinematics, estimation, optimization |
| `float32` | Images, point clouds, GPU exchange, memory-limited buffers |
| `uint8` | Image pixels (overflow wraps silently in fixed-width integer arithmetic) |
| `int16` / `int32` | Raw ADC and encoder counts |
| `bool` | Masks |
| structured dtypes | Fixed binary record layouts (packets, log records) |

Prefer `np.asarray` when you want to avoid copying an existing array and `np.array` when you need a guaranteed copy.

#### Shape, indexing, views, and copies

```python
a = np.arange(12).reshape(3, 4)               # reshape returns a view when possible
row = a[1]                                    # basic slicing: view
col = a[:, 2]                                 # view with non-unit stride
sub = a[::2, 1:3]                             # view

sel = a[[0, 2]]                               # integer (fancy) indexing: COPY
mask = a > 5
big = a[mask]                                 # boolean indexing: COPY, 1-D result

row[0] = 99                                   # modifies a (view)
sel[0, 0] = -1                                # does not modify a (copy)

print(np.shares_memory(a, row), np.shares_memory(a, sel))   # True False
b = a.copy()                                  # explicit deep copy of the data
```

Key ideas: `.T`, slicing, `reshape` (when contiguous), and `np.newaxis` produce views. Use `np.shares_memory` or the `.base` attribute to check. `np.ascontiguousarray` forces a C-contiguous layout, which some native libraries require.

#### Broadcasting

Broadcasting aligns shapes from the **trailing** axis. Two dimensions are compatible if they are equal or one of them is 1.

```python
pts = rng.normal(size=(1000, 3))              # 1000 points
offset = np.array([0.1, 0.0, -0.2])           # shape (3,)
moved = pts + offset                          # (1000, 3) + (3,) -> (1000, 3)

scale = rng.uniform(0.5, 2.0, size=1000)      # shape (1000,)
# pts * scale                                  # ERROR: (1000, 3) vs (1000,)
scaled = pts * scale[:, np.newaxis]           # (1000, 3) * (1000, 1) -> (1000, 3)

# Pairwise distances without loops: (N,1,3) - (1,M,3) -> (N,M,3)
A, B = rng.normal(size=(500, 3)), rng.normal(size=(300, 3))
D = np.linalg.norm(A[:, None, :] - B[None, :, :], axis=-1)   # (500, 300)
```

The pairwise-distance example allocates an $N \times M \times 3$ temporary. For large inputs use `scipy.spatial.distance.cdist` or a KD-tree.

#### Universal functions, reductions, and vectorization

```python
x = np.linspace(0, 2 * np.pi, 1000)
y = np.sin(x) ** 2 + np.cos(x) ** 2          # ufuncs: elementwise, compiled loops
print(np.allclose(y, 1.0))

data = rng.normal(size=(1000, 6))
mean = data.mean(axis=0)                      # reduce over samples
std = data.std(axis=0, ddof=1)                # ddof=1: sample standard deviation (Bessel's correction)
rms = np.sqrt((data ** 2).mean(axis=0))
cum = np.cumsum(data, axis=0)
idx = np.argmax(np.abs(data), axis=0)

clipped = np.clip(data, -1.0, 1.0)
cond = np.where(data > 0.5, 1.0, 0.0)         # vectorized if/else
```

Useful tools: `np.diff`, `np.gradient`, `np.trapezoid` (NumPy 2.0 name for the former `np.trapz`), `np.cumsum`, `np.searchsorted`, `np.unique`, `np.sort`, `np.argsort`, `np.einsum`, `np.tensordot`, and `np.select`.

**Avoiding temporaries and allocation** (helpful in loops that run repeatedly):

```python
out = np.empty_like(data)
np.multiply(data, 2.0, out=out)               # write into a preallocated array
np.add(out, mean, out=out)                    # in-place style: no new allocation
data *= 0.5                                   # in-place operator
```

In-place operations with mismatched dtypes can fail or truncate (for example adding floats into an integer array), so check dtypes.

#### Numerical stability and floating-point behavior

```python
print(0.1 + 0.2 == 0.3)                       # False
print(np.isclose(0.1 + 0.2, 0.3))             # True
print(np.finfo(np.float64).eps)               # about 2.22e-16 (machine epsilon)

x = np.array([1e16, 1.0, -1e16])
print(x.sum())                                # 0.0: precision loss from naive ordering
import math
print(math.fsum(x))                           # 1.0: exactly rounded summation
```

- `np.isclose` and `np.allclose` take `rtol` and `atol`. When comparing to zero, `atol` matters, because the default relative test alone never accepts small values near zero.
- `nan` propagates through arithmetic and compares unequal to itself. Use `np.isnan`, `np.isfinite`, `np.nanmean`, `np.nansum`, and related functions.
- Integer arrays of fixed width wrap around on overflow without an error (`np.uint8(250) + np.uint8(10)` gives 4 with a possible warning depending on how it is computed). Convert to a wider type before arithmetic on image data.
- Set `np.errstate(all="raise")` in tests to convert invalid operations (division by zero, overflow) into exceptions.

### Linear Algebra with `numpy.linalg`

```python
A = rng.normal(size=(6, 6))
b = rng.normal(size=6)

x = np.linalg.solve(A, b)                     # preferred over inv(A) @ b
print(np.allclose(A @ x, b))

Q, R = np.linalg.qr(A)                        # QR decomposition
U, s, Vt = np.linalg.svd(A)                   # SVD: singular values in descending order
w, V = np.linalg.eigh(A @ A.T)                # symmetric eigenproblem (real eigenvalues, ascending)
cond = np.linalg.cond(A)                      # condition number
rank = np.linalg.matrix_rank(A)
```

**Least squares** (calibration, model fitting) solves $\min_{\mathbf{x}} \lVert A\mathbf{x} - \mathbf{b} \rVert_2$:

```python
# Fit a line y = m*t + c to noisy data
t = np.linspace(0, 1, 50)
y = 2.0 * t + 0.5 + rng.normal(0, 0.05, size=t.size)
Amat = np.column_stack([t, np.ones_like(t)])
coef, residuals, rank, sv = np.linalg.lstsq(Amat, y, rcond=None)
print(coef)                                   # approximately [2.0, 0.5]
```

The normal equations $A^\top A \mathbf{x} = A^\top \mathbf{b}$ square the condition number, so prefer `lstsq` (SVD-based) or QR for ill-conditioned problems.

**Matrix operations and batching**

```python
R1 = np.eye(3); R2 = np.eye(3)
C = R1 @ R2                                   # matrix product: use @, not * (elementwise)
batch = rng.normal(size=(1000, 3, 3))
vecs = rng.normal(size=(1000, 3))
out = np.einsum("nij,nj->ni", batch, vecs)    # 1000 matrix-vector products in one call
out2 = (batch @ vecs[..., None])[..., 0]      # equivalent via batched matmul
```

`np.linalg.solve`, `inv`, `det`, and `svd` accept stacked matrices with the leading axes as batch dimensions.

**Homogeneous transforms** for rigid-body pose $T \in SE(3)$:

$$T = \begin{bmatrix} R & \mathbf{t} \\ \mathbf{0}^\top & 1 \end{bmatrix}, \qquad T^{-1} = \begin{bmatrix} R^\top & -R^\top \mathbf{t} \\ \mathbf{0}^\top & 1 \end{bmatrix}$$

```python
def make_T(R: np.ndarray, t: np.ndarray) -> np.ndarray:
    T = np.eye(4)
    T[:3, :3], T[:3, 3] = R, t
    return T

def inv_T(T: np.ndarray) -> np.ndarray:
    R, t = T[:3, :3], T[:3, 3]
    Ti = np.eye(4)
    Ti[:3, :3] = R.T                          # transpose is the inverse of a rotation matrix
    Ti[:3, 3] = -R.T @ t
    return Ti

def transform_points(T: np.ndarray, P: np.ndarray) -> np.ndarray:
    """P has shape (N, 3). Returns (N, 3)."""
    return P @ T[:3, :3].T + T[:3, 3]
```

Rotation matrices drift from orthonormality after many multiplications. Re-orthonormalize with an SVD or use quaternions (see `scipy.spatial.transform.Rotation`) and normalize periodically.

### Structured Data, Files, and Interop

```python
np.save("q.npy", data)                        # binary, preserves dtype and shape
loaded = np.load("q.npy", mmap_mode="r")      # memory-map large arrays without loading
np.savez_compressed("run.npz", q=data, t=t)   # several arrays in one file
np.savetxt("q.csv", data[:5], delimiter=",", header="q1,q2,q3,q4,q5,q6")

rec = np.dtype([("stamp", "<u8"), ("id", "<u2"), ("value", "<f4")])   # explicit endianness
buf = np.zeros(4, dtype=rec)
raw = buf.tobytes()
parsed = np.frombuffer(raw, dtype=rec)        # zero-copy view onto bytes (read-only for bytes)
```

- **Security:** `np.load(..., allow_pickle=True)` can execute arbitrary code from an untrusted file. Keep the default `allow_pickle=False` for data from outside your control.
- `np.frombuffer`, `memoryview`, and the buffer protocol let NumPy share memory with `bytes`, `mmap`, shared memory blocks, OpenCV images, and pybind11 or nanobind extensions without copying.
- For time-series logs, columnar formats (Parquet, HDF5, Zarr) scale better than text.

### SciPy

SciPy is organized in submodules. Import the ones you need explicitly (`from scipy import optimize`), since only the top-level namespace is minimal.

| Submodule | Purpose | Robotics examples |
| --- | --- | --- |
| `scipy.linalg` | Dense linear algebra (superset of `numpy.linalg`) | Matrix exponential, Riccati and Lyapunov solvers, Cholesky |
| `scipy.sparse`, `scipy.sparse.linalg` | Sparse matrices and solvers | SLAM and bundle adjustment normal equations |
| `scipy.optimize` | Root finding, minimization, least squares, curve fitting | Calibration, IK, trajectory optimization |
| `scipy.interpolate` | Splines and interpolators | Smooth trajectories, sensor resampling |
| `scipy.integrate` | Quadrature and ODE solvers | Dynamics simulation |
| `scipy.signal` | Filters, spectral analysis, resampling | IMU filtering, vibration analysis |
| `scipy.fft` | Fast Fourier transforms | Spectrum of motor current or vibration |
| `scipy.spatial` | KD-trees, distance, `transform.Rotation`, convex hulls | Nearest neighbor, rotation math, collision pre-checks |
| `scipy.stats` | Distributions and tests | Noise models, outlier tests, sensor statistics |
| `scipy.ndimage` | N-D image filtering and morphology | Occupancy grid processing |
| `scipy.io` | MATLAB `.mat`, WAV, and other formats | Legacy data exchange |
| `scipy.special` | Special functions | Bessel, error function, gamma |

#### Optimization and calibration

```python
import numpy as np
from scipy import optimize

# Nonlinear least squares: fit a circle (x-cx)^2 + (y-cy)^2 = r^2 to noisy 2-D points
rng = np.random.default_rng(1)
theta = rng.uniform(0, 2 * np.pi, 200)
pts = np.column_stack([3 + 2 * np.cos(theta), -1 + 2 * np.sin(theta)]) + rng.normal(0, 0.02, (200, 2))

def residuals(p: np.ndarray, pts: np.ndarray) -> np.ndarray:
    cx, cy, r = p
    return np.hypot(pts[:, 0] - cx, pts[:, 1] - cy) - r

p0 = np.array([pts[:, 0].mean(), pts[:, 1].mean(), 1.0])
sol = optimize.least_squares(residuals, p0, args=(pts,), loss="soft_l1")   # robust loss reduces outlier influence
print(sol.x, sol.success)                     # approximately [3, -1, 2]
```

- `least_squares` supports bounds, robust loss functions (`soft_l1`, `huber`, `cauchy`), and sparse Jacobians for large problems. Provide an analytic Jacobian (`jac=`) when available for speed and accuracy. Otherwise finite differences are used.
- `minimize` offers many methods: `BFGS`, `L-BFGS-B` (bounds), `SLSQP` (constraints), `trust-constr`, and `Nelder-Mead` (derivative-free). Nonconvex problems can converge to local minima, so try multiple initial guesses and check `sol.success` and `sol.message`.
- `curve_fit` wraps least squares for model fitting and returns a covariance estimate of the parameters.
- `root` and `fsolve` solve nonlinear systems, and `linear_sum_assignment` solves assignment problems (data association).

```python
# Numerical inverse kinematics for a planar 2-link arm
from scipy import optimize
l1, l2 = 1.0, 0.8

def fk(q: np.ndarray) -> np.ndarray:
    return np.array([l1 * np.cos(q[0]) + l2 * np.cos(q[0] + q[1]),
                     l1 * np.sin(q[0]) + l2 * np.sin(q[0] + q[1])])

target = np.array([1.2, 0.9])
sol = optimize.least_squares(lambda q: fk(q) - target, x0=np.array([0.3, 0.3]),
                             bounds=([-np.pi, -np.pi], [np.pi, np.pi]))
print(sol.x, np.linalg.norm(fk(sol.x) - target))   # small residual if reachable
```

#### Interpolation and trajectories

```python
from scipy import interpolate
import numpy as np

t_way = np.array([0.0, 1.0, 2.5, 4.0])
q_way = np.array([0.0, 0.8, 0.3, 1.0])

lin = interpolate.interp1d(t_way, q_way, kind="linear")
cs = interpolate.CubicSpline(t_way, q_way, bc_type="clamped")   # zero start/end velocity
pchip = interpolate.PchipInterpolator(t_way, q_way)             # monotone, no overshoot

tt = np.linspace(0, 4, 400)
q = cs(tt)
dq = cs(tt, 1)                                # first derivative: velocity
ddq = cs(tt, 2)                               # second derivative: acceleration
print(np.abs(dq).max(), np.abs(ddq).max())    # check against velocity and acceleration limits
```

Cubic splines are $C^2$ continuous but can overshoot between waypoints, which may violate joint limits, so check the bounds afterward or use `PchipInterpolator` where monotonicity matters. Also consider time-optimal parameterization tools for constrained trajectories. `RegularGridInterpolator` handles N-D grids (lookup tables, cost maps).

#### Signal processing

```python
from scipy import signal
import numpy as np

fs = 1000.0                                   # sampling rate in Hz
t = np.arange(0, 2, 1 / fs)
clean = np.sin(2 * np.pi * 5 * t)
noisy = clean + 0.4 * np.sin(2 * np.pi * 120 * t) + 0.1 * np.random.default_rng(0).normal(size=t.size)

sos = signal.butter(4, 20.0, btype="low", fs=fs, output="sos")   # second-order sections: numerically stable
zero_phase = signal.sosfiltfilt(sos, noisy)   # forward-backward: no phase lag, but non-causal (offline only)
causal = signal.sosfilt(sos, noisy)           # causal: suitable for online use, introduces phase delay

f, Pxx = signal.welch(noisy, fs=fs, nperseg=512)   # power spectral density estimate
peaks, props = signal.find_peaks(noisy, height=0.5, distance=50)
```

**Key Points**

- Use `output="sos"` with `sosfilt` and `sosfiltfilt` instead of transfer-function `(b, a)` form for high orders, since the latter can be numerically unstable.
- `filtfilt` and `sosfiltfilt` use future samples, so they cannot run in a real-time loop. For online filtering use `sosfilt` with saved state (`zi`) between chunks, and account for the phase delay in control loops.
- Choose the cutoff relative to the **Nyquist frequency** $f_s / 2$, and avoid aliasing by low-pass filtering before decimation (`signal.decimate` does this).
- The `fft` module supports real-input transforms (`rfft`) that halve the work for real signals.

```python
from scipy import fft
spec = np.abs(fft.rfft(noisy * signal.windows.hann(noisy.size)))   # window to reduce spectral leakage
freqs = fft.rfftfreq(noisy.size, d=1 / fs)
```

#### Rotations with `scipy.spatial.transform`

```python
from scipy.spatial.transform import Rotation as R, Slerp
import numpy as np

r = R.from_euler("xyz", [10, 20, 30], degrees=True)   # lowercase = extrinsic, uppercase = intrinsic
mat = r.as_matrix()                                    # 3x3 rotation matrix
quat = r.as_quat()                                     # [x, y, z, w] scalar-last by default
rotvec = r.as_rotvec()                                 # axis-angle vector

composed = r * R.from_euler("z", 90, degrees=True)     # rotation composition
pts_rot = composed.apply(np.array([[1.0, 0.0, 0.0]]))  # rotate points

# Spherical linear interpolation between orientations
key_times = [0.0, 1.0]
key_rots = R.from_euler("z", [0, 90], degrees=True)
slerp = Slerp(key_times, key_rots)
mid = slerp([0.5])[0]
print(mid.as_euler("z", degrees=True))                 # approximately [45.]
```

- Quaternion component order differs between libraries (SciPy uses scalar-last `x, y, z, w`, while many robotics libraries use scalar-first `w, x, y, z`). Verify the convention at every interface.
- Euler angle conventions (axis order, intrinsic versus extrinsic) and **gimbal lock** are common bug sources. Prefer quaternions or rotation matrices for computation, and convert to Euler angles only for display.

#### Spatial queries

```python
from scipy.spatial import cKDTree
import numpy as np

cloud = np.random.default_rng(3).uniform(-1, 1, size=(100_000, 3))
tree = cKDTree(cloud)
dist, idx = tree.query([[0.0, 0.0, 0.0]], k=5)            # 5 nearest neighbors
in_ball = tree.query_ball_point([0.0, 0.0, 0.0], r=0.1)   # all points within radius
```

`scipy.spatial.KDTree` is the current class name, and `cKDTree` remains available. Build the tree once and reuse it, since construction is the expensive step. For very large clouds, consider Open3D, PCL, or FLANN-style approximate methods.

#### ODE integration and simulation

```python
from scipy.integrate import solve_ivp
import numpy as np

g, L, b = 9.81, 1.0, 0.1                       # pendulum with viscous friction

def pendulum(t, y, tau):
    theta, omega = y
    return [omega, -(g / L) * np.sin(theta) - b * omega + tau(t)]

tau = lambda t: 0.5 * np.sin(2 * t)             # external torque input
sol = solve_ivp(pendulum, (0, 10), [0.5, 0.0], args=(tau,), method="RK45",
                t_eval=np.linspace(0, 10, 1000), rtol=1e-8, atol=1e-10)
print(sol.status, sol.y.shape)                  # status 0: reached the end of the interval
```

Choose `RK45` or `DOP853` for smooth non-stiff systems, and `Radau`, `BDF`, or `LSODA` for stiff systems (fast and slow dynamics, contact models). Discontinuities (impacts, switching inputs) need `events` handling and restarts, because adaptive solvers assume smoothness. For real-time simulation of rigid-body dynamics, use a physics engine, and reserve `solve_ivp` for analysis and prototyping.

#### Sparse linear algebra

```python
from scipy import sparse
from scipy.sparse.linalg import spsolve, lsqr
import numpy as np

n = 10_000
main = 2.0 * np.ones(n)
off = -1.0 * np.ones(n - 1)
K = sparse.diags([off, main, off], offsets=[-1, 0, 1], format="csc")   # 1-D Laplacian
f = np.ones(n)
x = spsolve(K, f)                                      # direct sparse solve
print(np.linalg.norm(K @ x - f))
```

Sparse formats: `csr` (fast row slicing and matrix-vector products), `csc` (fast column operations and direct solvers), and `coo` (efficient incremental construction, then convert). Building a sparse matrix element by element in `lil` or `coo` format and converting once is far faster than modifying a `csr` matrix in place. Large SLAM and calibration problems produce sparse normal equations, and libraries like Ceres, g2o, and GTSAM are better suited at scale.

#### Statistics

```python
from scipy import stats
import numpy as np

samples = np.random.default_rng(7).normal(loc=0.02, scale=0.01, size=500)
mu, sigma = stats.norm.fit(samples)                    # maximum-likelihood normal fit
stat, p = stats.shapiro(samples)                       # normality test
ci = stats.t.interval(0.95, df=samples.size - 1, loc=samples.mean(), scale=stats.sem(samples))
z = np.abs(stats.zscore(samples))
outliers = samples[z > 3.5]
print(mu, sigma, p, ci)
```

Robust statistics (median and median absolute deviation, `stats.median_abs_deviation`) are more resistant to sensor outliers than mean and standard deviation. Statistical tests assume independent samples, and consecutive sensor readings are often correlated, so interpret p-values with care.

### Pandas

Pandas provides `Series` (1-D labeled array) and `DataFrame` (2-D labeled table with per-column dtypes). It is built on NumPy arrays (and, optionally in recent versions, Apache Arrow-backed dtypes).

#### Loading and inspecting data

```python
import pandas as pd
import numpy as np

rng = np.random.default_rng(0)
n = 5000
df = pd.DataFrame({
    "stamp": pd.date_range("2025-01-01 12:00:00", periods=n, freq="10ms"),
    "joint": rng.choice(["shoulder", "elbow", "wrist"], size=n),
    "q": rng.normal(0.0, 0.5, size=n),
    "torque": rng.normal(0.0, 2.0, size=n),
})

print(df.head())
df.info()                                     # dtypes, non-null counts, memory
print(df.describe())                          # summary statistics of numeric columns

# CSV and Parquet I/O
df.to_csv("run.csv", index=False)
df2 = pd.read_csv("run.csv", parse_dates=["stamp"], dtype={"joint": "category"})
df.to_parquet("run.parquet")                  # needs pyarrow or fastparquet; columnar and compressed
```

Specify `dtype`, `usecols`, and `parse_dates` when reading large files, and use `chunksize` to stream files that do not fit in memory. Use `category` dtype for low-cardinality string columns to save memory. Parquet preserves dtypes and is much faster than CSV for large logs.

#### Selection and filtering

```python
df = df.set_index("stamp").sort_index()       # datetime index enables time-based operations

elbow = df[df["joint"] == "elbow"]            # boolean mask
fast = df.loc[df["q"].abs() > 1.0, ["joint", "q"]]     # label-based: .loc[rows, columns]
first_100 = df.iloc[:100]                     # position-based: .iloc
window = df.loc["2025-01-01 12:00:05":"2025-01-01 12:00:10"]   # slice by time
q_only = df["q"]                              # Series
```

Use `.loc` and `.iloc` for assignment to avoid chained-assignment problems (`df[mask]["q"] = 0` may modify a temporary copy). Enable **Copy-on-Write** (`pd.options.mode.copy_on_write = True`, and the default behavior in Pandas 3.0) for consistent semantics. Behavior differs between versions, so check the documentation for yours.

#### Grouping and aggregation

```python
summary = df.groupby("joint").agg(
    q_mean=("q", "mean"),
    q_std=("q", "std"),
    torque_rms=("torque", lambda s: float(np.sqrt((s ** 2).mean()))),
    samples=("q", "size"),
)
print(summary)

pivot = df.pivot_table(index=df.index.floor("1s"), columns="joint", values="torque", aggfunc="mean")
```

Prefer built-in aggregation names (`"mean"`, `"std"`) over Python lambdas, since built-ins run in optimized compiled code. `transform` returns a result aligned to the original rows (for example per-group normalization), while `agg` reduces each group to one row.

#### Time series: resampling, rolling windows, and alignment

```python
# Resample to 100 ms bins and take the mean (downsampling)
ds = df["q"].resample("100ms").mean()

# Rolling statistics: window in samples or time
smooth = df["q"].rolling(window=21, center=True, min_periods=1).mean()
rolling_std = df["q"].rolling("500ms").std()          # time-based window requires a datetime index

# Differences and rates
dt = df.index.to_series().diff().dt.total_seconds()
df["dq"] = df["q"].diff() / dt                        # finite-difference velocity (amplifies noise)

# Exponentially weighted mean (a simple causal low-pass filter)
df["q_ewm"] = df["q"].ewm(alpha=0.1, adjust=False).mean()
```

**Aligning asynchronous sensor streams** is a core robotics task. Use `merge_asof` to join each row of one stream to the nearest earlier (or nearest) timestamp of another:

```python
imu = pd.DataFrame({"stamp": pd.date_range("2025-01-01", periods=1000, freq="5ms"),
                    "gyro_z": rng.normal(size=1000)})
cam = pd.DataFrame({"stamp": pd.date_range("2025-01-01", periods=150, freq="33ms"),
                    "frame": np.arange(150)})

aligned = pd.merge_asof(cam.sort_values("stamp"), imu.sort_values("stamp"),
                        on="stamp", direction="nearest", tolerance=pd.Timedelta("5ms"))
print(aligned.head())          # rows without a match inside the tolerance get NaN
```

Both inputs must be sorted on the key. Always set a `tolerance` so that stale data is not silently matched. Time zones and clock sources matter: mixing wall-clock and monotonic timestamps, or naive and time-zone-aware datetimes, produces errors or wrong joins. Store times consistently (for example as UTC nanoseconds) and convert at display time.

#### Missing data, outliers, and cleaning

```python
df["q"] = df["q"].mask(df["q"].abs() > 5)             # mark impossible values as NaN
df["q"] = df["q"].interpolate(method="time", limit=5) # fill short gaps only
df = df.dropna(subset=["torque"])
df = df[~df.index.duplicated(keep="first")]           # drop duplicate timestamps
```

Fill only gaps that are short relative to the signal dynamics, and record that filling occurred. Interpolating across long dropouts fabricates data.

#### Merging, concatenating, and reshaping

```python
config = pd.DataFrame({"joint": ["shoulder", "elbow", "wrist"], "limit": [1.5, 2.0, 3.0]})
joined = df.reset_index().merge(config, on="joint", how="left", validate="many_to_one")
exceeded = joined[joined["q"].abs() > joined["limit"]]

runs = pd.concat([run1, run2], keys=["run1", "run2"], names=["run"])   # stack experiments
wide = df.reset_index().pivot(index="stamp", columns="joint", values="q")
long = wide.reset_index().melt(id_vars="stamp", var_name="joint", value_name="q")
```

The `validate=` argument of `merge` raises an error if key uniqueness assumptions fail, which catches silent row multiplication from duplicate keys.

#### Pandas and NumPy together

```python
arr = df["q"].to_numpy()                      # NumPy array (may be a view or a copy, dtype-dependent)
X = df[["q", "torque"]].to_numpy(dtype=np.float64)
df["speed"] = np.hypot(df["q"], df["torque"]) # NumPy ufuncs work on Series and preserve the index
```

Row-wise `df.apply(func, axis=1)` and `iterrows` run a Python function per row and are slow for large tables. Prefer vectorized column operations, `np.where`, `np.select`, or `groupby` built-ins. For heavy numeric work, extract NumPy arrays, compute, and write results back.

### Choosing Between the Libraries

| Task | Best tool | Reason |
| --- | --- | --- |
| Elementwise math, batched transforms, linear solves | NumPy | Lowest overhead, contiguous typed arrays |
| Filtering, optimization, splines, ODEs, KD-trees, rotations | SciPy | Vetted algorithms in compiled code |
| Labeled logs, timestamps, joins, group summaries | Pandas | Index alignment and time-series tools |
| Very large tables or out-of-core data | Polars, DuckDB, Dask, Arrow | Better memory efficiency and parallelism (third-party) |
| GPU arrays and automatic differentiation | CuPy, JAX, PyTorch | GPU execution, autograd |
| Symbolic derivation of kinematics and dynamics | SymPy | Exact expressions, code generation |
| Hot loops that cannot be vectorized | Numba, Cython, C++ via pybind11 or nanobind | Compiled speed |

### Performance Guidance

1. **Vectorize first.** Replace Python loops over array elements with array expressions, `einsum`, batched `matmul`, or SciPy routines.
2. **Mind memory traffic.** Large temporaries and copies can dominate. Use `out=` parameters, in-place operators, `float32` where precision allows, and process large data in chunks.
3. **Layout matters.** Operations along the contiguous axis are faster. Check `a.flags["C_CONTIGUOUS"]`, and avoid repeatedly slicing with large strides in hot paths.
4. **Control native threading.** BLAS-backed operations (`@`, `solve`, `svd`) use multiple threads by default. Set `OMP_NUM_THREADS` or `OPENBLAS_NUM_THREADS`, or use `threadpoolctl`, to avoid oversubscription when combining with process pools or when isolating cores for real-time work.
5. **Profile before optimizing.** Use `timeit`, `cProfile`, `line_profiler`, `py-spy`, and `tracemalloc`. Relative timings depend on array size, hardware, and library versions.
6. **Use the right algorithm.** A KD-tree query beats a brute-force distance matrix, a sparse solver beats a dense one for sparse systems, and `solve` beats `inv`.
7. **Avoid growth in loops.** Repeated `np.append`, `np.concatenate`, or `DataFrame.append`-style growth is quadratic. Collect pieces in a list and concatenate once, or preallocate.

```python
import numpy as np, timeit
a = np.random.default_rng(0).normal(size=1_000_000)

py_loop = "s = 0.0\nfor v in a:\n    s += v * v"
vec = "float(a @ a)"
print(timeit.timeit(py_loop, globals=globals(), number=1))   # slow: Python loop
print(timeit.timeit(vec, globals=globals(), number=1))       # fast: compiled dot product
```

The vectorized form is usually far faster, but the ratio varies by machine, so measure on your target hardware.

### Testing and Reproducibility

```python
import numpy as np
import numpy.testing as npt

def test_transform_roundtrip():
    rng = np.random.default_rng(0)
    from scipy.spatial.transform import Rotation as R
    Rm = R.random(random_state=0).as_matrix()
    T = make_T(Rm, rng.normal(size=3))
    P = rng.normal(size=(100, 3))
    back = transform_points(inv_T(T), transform_points(T, P))
    npt.assert_allclose(back, P, rtol=1e-10, atol=1e-12)

def test_no_nans_in_filter_output():
    out = my_filter(np.ones(100))
    assert np.isfinite(out).all()
```

- Use `numpy.testing.assert_allclose` with explicit tolerances, and `pandas.testing.assert_frame_equal` for tables.
- Seed random number generators (`np.random.default_rng(seed)`), and pass generators explicitly instead of relying on the legacy global state (`np.random.seed`).
- Use `hypothesis` (with `hypothesis.extra.numpy`) for property-based tests, such as "inverse transform recovers points" or "filter output length equals input length".
- Record library versions (`np.__version__`, `scipy.__version__`, `pd.__version__`) with experiment results, because algorithmic and default changes can shift numerical outputs slightly.

### Worked Example: Calibrating and Analyzing a Joint Encoder Log

Goal: load a joint log, clean it, estimate joint velocity with a smoothing filter, fit a friction model by least squares, and report per-joint statistics.

Friction model (Coulomb plus viscous): $\tau = b\,\dot{q} + c\,\operatorname{sign}(\dot{q}) + \tau_0$

```python
from __future__ import annotations

import numpy as np
import pandas as pd
from scipy import signal, optimize

def synthesize_log(n: int = 20_000, fs: float = 200.0, seed: int = 0) -> pd.DataFrame:
    rng = np.random.default_rng(seed)
    t = np.arange(n) / fs
    q = 0.8 * np.sin(2 * np.pi * 0.3 * t) + 0.2 * np.sin(2 * np.pi * 1.1 * t)
    dq_true = np.gradient(q, 1 / fs)
    b_true, c_true, tau0_true = 0.6, 0.35, 0.05
    tau = b_true * dq_true + c_true * np.sign(dq_true) + tau0_true + rng.normal(0, 0.05, n)
    q_meas = q + rng.normal(0, 2e-4, n)
    stamp = pd.to_datetime(np.round(t * 1e9).astype("int64"), unit="ns")
    return pd.DataFrame({"stamp": stamp, "q": q_meas, "tau": tau})

def estimate_velocity(q: np.ndarray, fs: float, cutoff: float = 15.0) -> np.ndarray:
    sos = signal.butter(4, cutoff, btype="low", fs=fs, output="sos")
    q_s = signal.sosfiltfilt(sos, q)                    # offline analysis: zero phase is acceptable
    return np.gradient(q_s, 1 / fs)

def fit_friction(dq: np.ndarray, tau: np.ndarray, deadband: float = 0.02) -> dict[str, float]:
    keep = np.abs(dq) > deadband                        # sign(dq) is unreliable near zero velocity
    A = np.column_stack([dq[keep], np.sign(dq[keep]), np.ones(keep.sum())])
    coef, *_ = np.linalg.lstsq(A, tau[keep], rcond=None)
    resid = tau[keep] - A @ coef
    return {"b": coef[0], "c": coef[1], "tau0": coef[2], "rmse": float(np.sqrt(np.mean(resid ** 2)))}

if __name__ == "__main__":
    fs = 200.0
    df = synthesize_log(fs=fs).set_index("stamp").sort_index()
    df = df[~df.index.duplicated(keep="first")]
    df["q"] = df["q"].mask(df["q"].abs() > 2.0).interpolate(method="time", limit=3)
    df = df.dropna()

    df["dq"] = estimate_velocity(df["q"].to_numpy(), fs)
    params = fit_friction(df["dq"].to_numpy(), df["tau"].to_numpy())
    print({k: round(v, 3) for k, v in params.items()})

    # Per-second summary with a robust statistic
    per_sec = df.resample("1s").agg({"dq": ["mean", "std"], "tau": ["median"]})
    print(per_sec.head(3))
```

**Output** (approximate, values depend on the seed and library versions)

```plaintext
{'b': 0.6, 'c': 0.35, 'tau0': 0.05, 'rmse': 0.05}
```

Design notes:

- `sosfiltfilt` gives a phase-free velocity estimate for **offline** analysis. An online estimator would use a causal filter or a state estimator (Kalman filter) and accept its delay.
- Differentiating a noisy position signal amplifies noise, so filter before differentiating, or fit a smoothing spline (`interpolate.make_smoothing_spline` in recent SciPy versions) and differentiate the fit.
- The velocity dead band avoids fitting the discontinuous `sign` term where velocity is near zero, which is dominated by noise and stiction effects that this model does not capture.
- Least squares recovers the parameters because the model is linear in $b$, $c$, and $\tau_0$. A nonlinear friction model (Stribeck) would use `optimize.least_squares` instead.
- The fit quality should be validated on a held-out log with different velocity profiles, since fitting and evaluating on the same data hides model error.

### Design Guidance

1. **Keep data in NumPy arrays or DataFrames with explicit dtypes and units**, and document units and frame conventions (radians versus degrees, scalar-first versus scalar-last quaternions, frame names) in code and docstrings.
2. **Vectorize and batch**, and keep Python loops for orchestration rather than per-element math.
3. **Prefer solvers and decompositions to explicit inverses**, and check condition numbers when results look unstable.
4. **Use tolerances** for float comparisons, seed random generators, and test numerical code with known analytic answers.
5. **Separate offline and online algorithms.** Zero-phase filters and global fits are for analysis. Real-time paths need causal, bounded-time implementations, ideally in compiled code.
6. **Validate data at boundaries**: sort and deduplicate timestamps, check for NaN, infinity, and out-of-range values, and log what was corrected.
7. **Choose storage formats deliberately**: `.npy` and `.npz` for arrays, Parquet or HDF5 for tables and long logs, and avoid pickle for untrusted or long-lived data.
8. **Control threading and memory** in production processes (BLAS thread counts, chunked processing).
9. **Pin library versions** and record them with experiment results.
10. **Reach for compiled or specialized tools** (Numba, C++ extensions, Ceres, GTSAM, Polars) when profiling shows the stack is the bottleneck.

### Common Pitfalls

1. **Confusing `*` and `@`.** `*` is elementwise multiplication, and `@` is matrix multiplication.
2. **Views modified by accident.** Slices share memory with the original, so writing to a slice changes the source. Call `.copy()` when independence is needed.
3. **Broadcasting surprises**, such as `(N,)` combined with `(N, 1)` producing an `(N, N)` result instead of an error.
4. **Integer overflow and truncation** in `uint8` image arithmetic or when assigning floats into integer arrays.
5. **Comparing floats with `==`** instead of `np.isclose` and `np.allclose` with sensible tolerances.
6. **Using `inv(A) @ b`** instead of `solve(A, b)`, which is slower and less accurate.
7. **Euler angle and quaternion convention mismatches** between SciPy, ROS, and other libraries, and gimbal lock in Euler representations.
8. **Non-causal filters in control loops.** `filtfilt` uses future data and cannot be used online.
9. **Aliasing** from resampling or decimation without a low-pass filter, and cutoffs specified in the wrong units (normalized frequency versus hertz).
10. **Differentiating noisy data** without smoothing, producing velocity and acceleration estimates dominated by noise.
11. **Chained assignment in Pandas** (`df[mask]["col"] = value`), which may not modify the original. Use `.loc`.
12. **Row-wise `apply` and `iterrows`** on large tables, which are slow. Vectorize instead.
13. **Unsorted or duplicated timestamps** breaking `merge_asof`, `resample`, `interpolate(method="time")`, and rolling operations.
14. **Mixing time zones or clock sources**, for example naive and aware datetimes, or ROS time and wall-clock time.
15. **Growing arrays or DataFrames inside loops** with repeated append, causing quadratic time.
16. **Thread oversubscription** when BLAS threads multiply with process pools, hurting throughput and timing.
17. **Assuming deprecated APIs still exist.** NumPy 2.x removed several aliases (for example `np.float_`, and `np.trapz` was renamed to `np.trapezoid`), and Pandas removed or changed behaviors across major versions. Check release notes when upgrading.
18. **Loading untrusted pickled data** with `np.load(allow_pickle=True)` or `pd.read_pickle`, which can execute arbitrary code.
19. **Treating library results as ground truth.** Optimizers can return local minima or `success=False`, and statistical tests depend on assumptions. Check diagnostics and validate against held-out data.

**Conclusion**

NumPy, SciPy, and Pandas form a complementary toolkit for the numerical side of robotics: NumPy supplies fast, typed, vectorized array computation and linear algebra, SciPy supplies robust algorithms for optimization, interpolation, filtering, rotations, spatial queries, and differential equations, and Pandas supplies labeled, time-aware tables for logs and experiments. Effective use rests on a few disciplines: think in whole-array operations, understand views, copies, dtypes, and broadcasting, prefer numerically stable solvers, keep offline analysis separate from online real-time code, align and clean data explicitly, and test with tolerances and seeded randomness. Pin versions, measure on the target hardware, and move deadline-critical or performance-critical kernels into compiled code once profiling justifies it.

**Related Topics**

- NumPy internals: strides, memory layout, `einsum` optimization, structured arrays, and the buffer protocol
- SciPy `linalg` for matrix functions, Riccati and Lyapunov equations, and control-oriented computations
- State estimation: Kalman filters, particle filters, and libraries such as FilterPy
- Lie groups and rigid-body math with Sophus, `manif`, `pytransform3d`, and `scipy.spatial.transform`
- Trajectory optimization and motion planning libraries (Ruckig, TOPP-RA, Drake, CasADi)
- Nonlinear least squares and factor graphs: Ceres, g2o, GTSAM, and `scipy.optimize.least_squares`
- Polars, DuckDB, Dask, and Apache Arrow for large-scale tabular data
- Plotting and visualization with Matplotlib, Plotly, and PlotJuggler for robot logs
- Numba, Cython, JAX, and CuPy for accelerating numerical kernels
- Reading rosbag2 (MCAP) recordings into NumPy and Pandas structures
- Numerical analysis topics: conditioning, backward stability, and floating-point error analysis