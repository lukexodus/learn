## Performance Techniques


### Overview

Python is productive but slow in tight numerical loops because each operation goes through dynamic type checks, object boxing, and interpreter dispatch. Robotics and automation workloads (point-cloud transforms, inverse-kinematics sweeps, occupancy-grid updates, filter banks, trajectory sampling, image preprocessing) often hit this limit, particularly inside control loops with fixed deadlines.

Three complementary strategies move the hot path out of the interpreter:

- **Vectorization** expresses computation as whole-array operations executed by precompiled C/Fortran kernels (NumPy, SciPy).
- **Numba** is a just-in-time (JIT) compiler that translates a subset of Python and NumPy code to machine code through LLVM.
- **Cython** is an ahead-of-time compiler that translates Python-like code with optional C type declarations into C extensions.

**Key Points**

- Measure first. Optimize only the code a profiler shows to be hot.
- Try algorithmic improvements and vectorization before reaching for compilers.
- Numba is usually the lowest-effort compiler option for numeric loops; Cython offers more control and is better for wrapping C/C++ libraries and shipping compiled wheels.
- Speedups depend on hardware, data sizes, library versions, and code shape. Figures in this document are illustrative, not benchmarked results [Unverified].
- None of these techniques substitutes for hard real-time guarantees; Python and its garbage collector are not real-time systems.

### Decision Guide

| Situation | First choice | Why |
| --- | --- | --- |
| Elementwise math over arrays | Vectorization | Already runs in compiled kernels |
| Loop with data-dependent branches or recurrences (filters, integrators) | Numba | Loops are hard to vectorize, easy to JIT |
| Need to wrap a C/C++ library or ship a compiled extension | Cython | First-class C interop |
| I/O-bound code (serial, network, disk) | Threads or `asyncio` | Compute is not the bottleneck |
| Large parallel workloads across cores | Numba `prange`, `multiprocessing`, or `joblib` | Bypass single-thread limits |
| Massive data-parallel workloads | GPU libraries (CuPy, Numba CUDA, JAX) | Thousands of parallel lanes |

### Step Zero: Profile Before Optimizing

```bash
python -m cProfile -o out.prof controller.py
python -m pstats out.prof          # interactive browser
pip install snakeviz line_profiler
snakeviz out.prof                  # visual call tree
kernprof -l -v controller.py       # line-by-line (functions decorated with @profile)
```

```python
import timeit

setup = "import numpy as np; x = np.random.rand(1_000_000)"
print(timeit.timeit("np.sqrt(x)", setup=setup, number=100) / 100)
```

Notes on measurement:

- Use `time.perf_counter()` for wall-clock timing; use `timeit` for micro-benchmarks.
- Benchmark on representative data sizes and on the target hardware (for example the robot's embedded computer, not only a workstation).
- For real-time loops, track worst-case and percentile latency (p99, max), not just the mean.

### Vectorization

#### Concept

A vectorized operation applies a function to a whole array in one call. The loop still exists, but it runs in compiled code with contiguous memory access and, in many cases, SIMD instructions.

```python
import numpy as np

# Pure Python: transform N points by a 3x3 rotation matrix
def rotate_loop(points, R):
    out = []
    for p in points:
        out.append([
            R[0][0]*p[0] + R[0][1]*p[1] + R[0][2]*p[2],
            R[1][0]*p[0] + R[1][1]*p[1] + R[1][2]*p[2],
            R[2][0]*p[0] + R[2][1]*p[1] + R[2][2]*p[2],
        ])
    return out

# Vectorized: single matrix multiplication
def rotate_vec(points: np.ndarray, R: np.ndarray) -> np.ndarray:
    return points @ R.T          # points shape (N, 3)
```

The transform applied is the standard rigid-body rotation of each point:

$$\mathbf{p}'_i = R\,\mathbf{p}_i \quad\Longleftrightarrow\quad P' = P\,R^{\top}$$

where $P$ stacks the points as rows.

#### Core Tools

**Universal functions (ufuncs)** operate elementwise with broadcasting:

```python
import numpy as np

angles = np.linspace(0, 2*np.pi, 1_000_000)
x = np.cos(angles)
y = np.sin(angles)
speed = np.hypot(x, y)
```

**Broadcasting** aligns arrays of different shapes without copying. Example: pairwise distances between $N$ robot positions and $M$ obstacles.

```python
def pairwise_distances(robots: np.ndarray, obstacles: np.ndarray) -> np.ndarray:
    # robots: (N, 2), obstacles: (M, 2) -> (N, M)
    diff = robots[:, None, :] - obstacles[None, :, :]   # (N, M, 2)
    return np.sqrt((diff ** 2).sum(axis=-1))
```

$$d_{ij} = \lVert \mathbf{r}_i - \mathbf{o}_j \rVert_2$$

This allocates an $N \times M \times 2$ intermediate. For large inputs use `scipy.spatial.distance.cdist` or a KD-tree (`scipy.spatial.cKDTree`) to reduce memory and time.

**Boolean masks and `np.where`** replace branches:

```python
def saturate(u: np.ndarray, lo: float, hi: float) -> np.ndarray:
    return np.clip(u, lo, hi)

def deadband(error: np.ndarray, eps: float) -> np.ndarray:
    return np.where(np.abs(error) < eps, 0.0, error)
```

**`einsum` and `matmul`** express batched linear algebra:

```python
# Batch of K rotation matrices applied to K vectors
# Rs: (K, 3, 3), vs: (K, 3) -> (K, 3)
out = np.einsum("kij,kj->ki", Rs, vs)
out2 = (Rs @ vs[:, :, None])[:, :, 0]     # equivalent
```

#### Performance Considerations

| Concern | Guidance |
| --- | --- |
| Temporary arrays | Chained expressions like `a*b + c*d` create intermediates; use `out=` parameters or `numexpr` for large arrays |
| Memory layout | Prefer contiguous arrays (`np.ascontiguousarray`); iterate along the last axis for C-ordered data |
| `dtype` | `float32` halves memory bandwidth versus `float64`; verify accuracy is acceptable for your algorithm |
| Copies vs views | Slicing returns views; fancy indexing returns copies |
| Small arrays | NumPy call overhead (roughly microseconds per call) dominates for tiny arrays; loops in Numba may win |

```python
# In-place operations avoid allocation
buf = np.empty_like(x)
np.multiply(x, 2.0, out=buf)
np.add(buf, y, out=buf)
```

#### When Vectorization Fails

Recurrences where step $k$ depends on step $k-1$ resist vectorization, for example an exponential moving average or an IIR filter:

$$y_k = \alpha\, x_k + (1-\alpha)\, y_{k-1}$$

Some cases have library solutions (`scipy.signal.lfilter`, `np.cumsum`, `np.maximum.accumulate`). Otherwise, a compiled loop (Numba or Cython) is the appropriate tool.

```python
from scipy.signal import lfilter

alpha = 0.1
y = lfilter([alpha], [1, -(1 - alpha)], x)   # EMA without a Python loop
```

### Numba

#### Concept

Numba compiles decorated functions to native code the first time they are called with a given set of argument types, then caches the compiled version in memory (and optionally on disk). It supports a large subset of Python and most of NumPy's array functionality.

```bash
pip install numba
```

Numba versions are tied to specific NumPy and Python versions; check the compatibility table of the release you install.

#### Basic Usage

```python
import numpy as np
from numba import njit

@njit
def ema(x, alpha):
    y = np.empty_like(x)
    y[0] = x[0]
    for k in range(1, x.size):
        y[k] = alpha * x[k] + (1.0 - alpha) * y[k - 1]
    return y

x = np.random.rand(1_000_000)
ema(x, 0.1)            # first call: compile + run
ema(x, 0.1)            # subsequent calls: run compiled code
```

`@njit` is shorthand for `@jit(nopython=True)`. In nopython mode the function either compiles fully to machine code or raises an error, which avoids silent fallback to slow object mode.

#### Compilation Model

```mermaid
flowchart TD
    A[Python function decorated with @njit] --> B[First call with argument types]
    B --> C[Type inference on bytecode]
    C --> D[Lower to Numba IR]
    D --> E[LLVM optimization and codegen]
    E --> F[Native machine code cached per type signature]
    F --> G[Execute]
    H[Later calls, same types] --> F
    I[Later calls, new types] --> B
```

#### Common Options

| Option | Effect |
| --- | --- |
| `cache=True` | Persist compiled code to `__pycache__` to avoid recompilation across runs |
| `fastmath=True` | Permit reassociation and other unsafe floating-point optimizations; may change results, NaN/Inf handling |
| `parallel=True` | Enable automatic parallelization of array expressions and `prange` loops |
| `nogil=True` | Release the GIL so threads can run the function concurrently |
| `boundscheck=True` | Enable array bounds checking (useful while debugging) |
| Explicit signature | Eager compilation, for example `@njit("float64[:](float64[:], float64)")` |

```python
from numba import njit, prange

@njit(parallel=True, cache=True, fastmath=True)
def batch_fk(theta1, theta2, l1, l2):
    n = theta1.size
    out = np.empty((n, 2))
    for i in prange(n):
        out[i, 0] = l1 * np.cos(theta1[i]) + l2 * np.cos(theta1[i] + theta2[i])
        out[i, 1] = l1 * np.sin(theta1[i]) + l2 * np.sin(theta1[i] + theta2[i])
    return out
```

This computes planar 2-link forward kinematics:

$$x = l_1\cos\theta_1 + l_2\cos(\theta_1+\theta_2), \qquad y = l_1\sin\theta_1 + l_2\sin(\theta_1+\theta_2)$$

`prange` iterations must be independent; race conditions on shared writes are the programmer's responsibility, although Numba recognizes simple reductions (`+=`, `*=`) as such.

#### Vectorized Functions

`@vectorize` builds a NumPy ufunc from a scalar function, optionally targeting multiple threads or CUDA:

```python
from numba import vectorize

@vectorize(["float64(float64, float64)"], target="parallel")
def wrap_angle_diff(a, b):
    d = a - b
    return (d + np.pi) % (2 * np.pi) - np.pi
```

#### Structured Data: Jitclasses and NumPy Structured Arrays

```python
from numba import njit, float64
from numba.experimental import jitclass

spec = [("kp", float64), ("ki", float64), ("kd", float64),
        ("integral", float64), ("prev_error", float64)]

@jitclass(spec)
class PID:
    def __init__(self, kp, ki, kd):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.integral = 0.0
        self.prev_error = 0.0

    def update(self, error, dt):
        self.integral += error * dt
        deriv = (error - self.prev_error) / dt
        self.prev_error = error
        return self.kp * error + self.ki * self.integral + self.kd * deriv
```

`jitclass` is part of Numba's experimental API and has restrictions (limited inheritance, restricted attribute types); consult the documentation of your Numba version.

#### Supported and Unsupported Features

- Supported: numeric scalars, NumPy arrays and many NumPy functions, tuples, basic loops and branching, math functions, typed lists and dicts (`numba.typed`).
- Limited or unsupported: arbitrary Python objects, most third-party libraries (pandas, OpenCV calls, ROS message classes), dynamic attribute creation, generators in some forms, exceptions with rich messages.
- Pattern: keep Numba code as pure numeric kernels operating on arrays and scalars, and call them from ordinary Python that handles I/O, logging, and message objects.

#### Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Timing the first call | Includes compile time; misleading benchmarks | Warm up, then time; use `cache=True` |
| Type instability (variable changes type) | Compilation error or slow code | Keep each variable a single type |
| Globals treated as constants | Later changes to a global are ignored in compiled code | Pass values as arguments |
| `fastmath=True` without validation | Altered rounding, NaN handling | Compare results against the unoptimized version |
| Compilation latency at startup in a robot process | Delays the first control cycle | Warm up at initialization or use eager signatures with `cache=True` |
| Calling Python objects inside `@njit` | Compile error | Refactor to arrays and scalars |
| Debugging | Tracebacks and debuggers behave differently | Set `NUMBA_DISABLE_JIT=1` to run as plain Python |

### Cython

#### Concept

Cython compiles `.pyx` (or annotated `.py`) files to C, which is then compiled into a Python extension module. Adding static C types (`cdef`, typed memoryviews) lets loops run at C speed, and Cython can call C/C++ libraries directly. Unlike Numba, compilation happens at build time, so there is no JIT warm-up cost at runtime.

```bash
pip install cython
```

A C compiler is required (GCC/Clang on Linux and macOS, MSVC Build Tools on Windows).

#### Basic Example

```cython
# ema_cy.pyx
# cython: boundscheck=False, wraparound=False, cdivision=True
import numpy as np
cimport numpy as cnp

def ema(double[::1] x, double alpha):
    cdef Py_ssize_t n = x.shape[0]
    cdef Py_ssize_t k
    cdef double[::1] y = np.empty(n, dtype=np.float64)
    y[0] = x[0]
    for k in range(1, n):
        y[k] = alpha * x[k] + (1.0 - alpha) * y[k - 1]
    return np.asarray(y)
```

`double[::1]` is a typed memoryview of a C-contiguous array of doubles. The compiler directives at the top disable bounds checking, negative-index handling, and Python-style division checks. These make code faster but move responsibility for index safety to the programmer, so enable them only after the code is verified.

#### Building the Extension

```toml
# pyproject.toml
[build-system]
requires = ["setuptools>=64", "wheel", "cython>=3.0", "numpy"]
build-backend = "setuptools.build_meta"
```

```python
# setup.py
from setuptools import setup, Extension
from Cython.Build import cythonize
import numpy as np

extensions = [
    Extension(
        "robot_control.ema_cy",
        ["src/robot_control/ema_cy.pyx"],
        include_dirs=[np.get_include()],
        extra_compile_args=["-O3"],
    )
]

setup(ext_modules=cythonize(extensions, language_level=3))
```

```bash
pip install -e .          # builds the extension in place
python setup.py build_ext --inplace   # alternative during development
```

For quick experiments, `pyximport` or the Jupyter `%%cython` magic compiles on import; use a proper build for anything shipped.

#### Pure-Python Mode

Cython 3 can compile ordinary `.py` files using annotations, keeping the source valid Python:

```python
# ema_pure.py
import cython
import numpy as np

@cython.boundscheck(False)
@cython.wraparound(False)
def ema(x: cython.double[::1], alpha: cython.double):
    n: cython.Py_ssize_t = x.shape[0]
    y = np.empty(n)
    y_view: cython.double[::1] = y
    k: cython.Py_ssize_t
    y_view[0] = x[0]
    for k in range(1, n):
        y_view[k] = alpha * x[k] + (1.0 - alpha) * y_view[k - 1]
    return y
```

This runs as ordinary (slow) Python if uncompiled, which helps debugging and portability.

#### `cdef`, `cpdef`, and `def`

| Keyword | Callable from | Notes |
| --- | --- | --- |
| `def` | Python and Cython | Standard Python function; argument parsing overhead |
| `cdef` | Cython only | C function; fastest for internal helpers |
| `cpdef` | Python and Cython | Dual entry point; C speed when called from Cython |

```cython
cdef inline double clamp(double v, double lo, double hi) nogil:
    if v < lo:
        return lo
    if v > hi:
        return hi
    return v

def saturate(double[::1] u, double lo, double hi):
    cdef Py_ssize_t i
    cdef Py_ssize_t n = u.shape[0]
    with nogil:
        for i in range(n):
            u[i] = clamp(u[i], lo, hi)
```

The `nogil` sections release the Global Interpreter Lock, allowing true multi-threading (for example with `cython.parallel.prange` and OpenMP).

#### Parallel Loops

```cython
# distutils: extra_compile_args = -fopenmp
# distutils: extra_link_args = -fopenmp
from cython.parallel cimport prange

def sum_squares(double[::1] x):
    cdef Py_ssize_t i, n = x.shape[0]
    cdef double total = 0.0
    for i in prange(n, nogil=True):
        total += x[i] * x[i]
    return total
```

OpenMP flags and availability vary by compiler and platform; macOS Clang, for example, needs extra setup.

#### Wrapping C/C++ Libraries

Cython's strength is bridging to native code, such as a vendor motor-driver SDK or a C++ kinematics library:

```cython
# kin_wrapper.pyx
# distutils: language = c++
from libcpp.vector cimport vector

cdef extern from "kinematics.hpp":
    cdef cppclass Arm:
        Arm(double l1, double l2) except +
        vector[double] forward(double t1, double t2)

cdef class PyArm:
    cdef Arm* c_arm

    def __cinit__(self, double l1, double l2):
        self.c_arm = new Arm(l1, l2)

    def __dealloc__(self):
        del self.c_arm

    def forward(self, double t1, double t2):
        return list(self.c_arm.forward(t1, t2))
```

`__dealloc__` frees the C++ object; forgetting it leaks memory. For larger C++ APIs, alternatives such as `pybind11` or `nanobind` are common.

#### Inspecting Generated Code

```bash
cython -a ema_cy.pyx       # writes ema_cy.html
```

The annotated HTML highlights lines by how much Python C-API interaction they use; yellow (heavily interacting) lines inside a hot loop signal missing type declarations.

#### Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Disabling `boundscheck` prematurely | Silent memory corruption on bad indices | Develop with checks on; disable after testing |
| Missing type declarations in loops | Little or no speedup | Inspect `cython -a` output |
| Build toolchain differences across machines | "Works on my machine" failures | Build wheels in CI (`cibuildwheel`) |
| Forgetting `language_level=3` | Python 2 semantics on older Cython versions | Set it explicitly |
| Releasing the GIL around Python object access | Crashes | Only touch C types inside `nogil` blocks |
| Cross-compiling for embedded targets | Wrong architecture binaries | Build with the target toolchain or in target-architecture containers |

### Comparing the Approaches

| Aspect | Vectorization (NumPy) | Numba | Cython |
| --- | --- | --- | --- |
| Effort | Low | Low | Medium to high |
| Compile step | None | JIT at runtime (cacheable) | Build time |
| Startup latency | None | Compile on first call [warm-up needed] | None |
| Loops with recurrences | Poor fit | Good | Good |
| C/C++ interop | Via `ctypes`/others | Limited (`cffi`, `ctypes` calls) | Excellent |
| Deployment | Pure wheels | Requires Numba + LLVM (`llvmlite`) at runtime | Ships compiled binaries |
| Debuggability | Excellent | Moderate (`NUMBA_DISABLE_JIT`) | Moderate (pure-Python mode helps) |
| Parallelism | Multi-threaded BLAS in some ops | `parallel=True`, `prange` | `prange` with OpenMP |
| Typical target | Array math | Numeric kernels | Libraries, extensions, wrappers |

### End-to-End Example: Benchmarking Three Implementations

The task: compute the moving-average filter of a sensor stream with a window of $W$ samples.

$$\bar{x}_k = \frac{1}{W}\sum_{j=0}^{W-1} x_{k-j}$$

```python
import time
import numpy as np
from numba import njit

def moving_avg_python(x, w):
    out = [0.0] * (len(x) - w + 1)
    for i in range(len(out)):
        s = 0.0
        for j in range(w):
            s += x[i + j]
        out[i] = s / w
    return out

def moving_avg_numpy(x, w):
    c = np.cumsum(np.insert(x, 0, 0.0))
    return (c[w:] - c[:-w]) / w

@njit(cache=True)
def moving_avg_numba(x, w):
    n = x.size - w + 1
    out = np.empty(n)
    s = 0.0
    for j in range(w):
        s += x[j]
    out[0] = s / w
    for i in range(1, n):
        s += x[i + w - 1] - x[i - 1]
        out[i] = s / w
    return out

x = np.random.rand(200_000)
w = 50

moving_avg_numba(x[:100], 5)    # warm-up compile

def bench(fn, *args, repeat=5):
    best = float("inf")
    for _ in range(repeat):
        t0 = time.perf_counter()
        fn(*args)
        best = min(best, time.perf_counter() - t0)
    return best

for name, fn, arg in [
    ("python", moving_avg_python, x.tolist()),
    ("numpy ", moving_avg_numpy, x),
    ("numba ", moving_avg_numba, x),
]:
    print(f"{name}: {bench(fn, arg, w) * 1e3:8.2f} ms")
```

**Output** (illustrative shape only; actual numbers depend on hardware and versions [Unverified]):

```plaintext
python:  2400.00 ms
numpy :     2.00 ms
numba :     0.30 ms
```

The pure-Python version is orders of magnitude slower because it performs $O(NW)$ interpreted operations. The NumPy version uses a cumulative-sum identity to run in $O(N)$ in compiled code, and the Numba version uses a running-sum update, also $O(N)$, without allocating intermediate arrays. Note that the algorithmic change (from $O(NW)$ to $O(N)$) contributes as much as the compilation step.

Floating-point drift: the running-sum and cumulative-sum forms accumulate rounding error differently from the direct sum; for very long streams, verify numerical accuracy against a reference.

### Performance in Real-Time and Embedded Contexts

**Key Points**

- Python garbage collection and allocation can introduce latency spikes; preallocate buffers and reuse them inside control loops.
- Consider `gc.disable()` or `gc.freeze()` around critical sections only after profiling, and understand the memory implications.
- Avoid allocating arrays inside the loop; use `out=` parameters and persistent buffers.
- Warm up JIT-compiled functions before the control loop starts, so compilation does not consume a control cycle.
- Pin processes to CPU cores and set real-time scheduling priorities at the OS level where the platform supports it.
- For hard real-time requirements (fixed microsecond deadlines), move the critical loop to C/C++/Rust or a real-time controller and use Python for supervision and planning.
- Set `OMP_NUM_THREADS`, `MKL_NUM_THREADS`, and `NUMBA_NUM_THREADS` deliberately; oversubscribed thread pools can hurt latency on small embedded CPUs.

```python
import numpy as np
from numba import njit

@njit(cache=True)
def control_step(state, ref, gains, out):
    # writes into preallocated `out`; no allocation in the hot path
    for i in range(state.size):
        out[i] = gains[i] * (ref[i] - state[i])

# initialization phase
state = np.zeros(6)
ref = np.zeros(6)
gains = np.full(6, 2.5)
out = np.empty(6)
control_step(state, ref, gains, out)      # warm-up before entering the loop
```

### Other Tools Worth Knowing

| Tool | Role |
| --- | --- |
| `numexpr` | Evaluates array expressions in fused, multi-threaded chunks, reducing temporaries |
| `scipy.spatial`, `scipy.sparse`, `scipy.signal` | Optimized algorithms that replace hand-written loops |
| `JAX` | JIT and automatic differentiation on CPU/GPU/TPU with a NumPy-like API |
| `CuPy` | NumPy-compatible GPU arrays for NVIDIA GPUs |
| `pybind11` / `nanobind` | Bind C++ code to Python with modern C++ APIs |
| `cffi` / `ctypes` | Call C shared libraries without a compile step in Python |
| `Rust` with `PyO3` / `maturin` | Write safe native extensions in Rust |
| `mypyc` | Compile type-annotated Python modules to C extensions |
| `multiprocessing` / `concurrent.futures` / `joblib` | Process-level parallelism across cores |
| `asyncio` / `threading` | Concurrency for I/O-bound sensor and network code |

### Optimization Workflow

```mermaid
flowchart TD
    A[Performance problem observed] --> B[Profile: cProfile, line_profiler]
    B --> C{Hot spot identified?}
    C -->|no| B
    C -->|yes| D[Improve algorithm and data structures]
    D --> E{Fast enough?}
    E -->|yes| Z[Add regression benchmark and stop]
    E -->|no| F[Vectorize with NumPy/SciPy]
    F --> G{Fast enough?}
    G -->|yes| Z
    G -->|no| H{Loop-heavy numeric kernel?}
    H -->|yes| I[Numba njit]
    H -->|no, needs C/C++ interop or shipping binaries| J[Cython or pybind11]
    I --> K{Fast enough?}
    J --> K
    K -->|yes| Z
    K -->|no| L[Parallelize, use GPU, or move to native real-time code]
    L --> Z
```

### Testing and Validating Optimized Code

Optimized code must produce the same results as the reference implementation within a justified tolerance. Keep the simple version as an oracle and compare in tests:

```python
import numpy as np
import pytest

@pytest.mark.parametrize("w", [1, 5, 50])
def test_numba_matches_numpy(w):
    rng = np.random.default_rng(seed=0)
    x = rng.random(10_000)
    np.testing.assert_allclose(
        moving_avg_numba(x, w), moving_avg_numpy(x, w), rtol=1e-9, atol=1e-12
    )
```

Add benchmark tests (for example with `pytest-benchmark`) so performance regressions are detected in CI. Keep `NUMBA_DISABLE_JIT=1` runs in the test matrix so the pure-Python paths stay correct.

### Best Practices

**Key Points**

- Profile first; optimize the measured bottleneck, not the suspected one.
- Improve the algorithm before the implementation: $O(N \log N)$ beats a fast $O(N^2)$ for large $N$.
- Keep numeric kernels small, pure, and array-based so they are easy to compile, test, and reuse.
- Preserve a readable reference implementation and test the optimized version against it.
- Avoid premature use of `fastmath` and disabled bounds checks; enable them only after validation.
- Preallocate and reuse buffers inside control loops.
- Pin dependency versions (NumPy, Numba, Cython, compiler toolchains) because compiled behavior and compatibility change between releases.
- Benchmark on the target hardware and report tail latency for real-time paths.
- Document why each optimization exists so future maintainers do not "simplify" it away.

### Conclusion

Vectorization, Numba, and Cython form a ladder of increasing control and effort. Vectorization removes interpreter overhead for array-shaped problems with almost no cost; Numba compiles numeric loops with a decorator; Cython offers ahead-of-time compilation, fine-grained C-level control, and native library integration. In robotics, the right choice depends on the shape of the computation, the deployment target, and latency requirements, and every choice should be justified by measurement and protected by regression tests. Actual speedups and compatibility details vary with hardware, data size, and tool versions, so verify against your own environment and the current documentation.

**Related Topics**

- Profiling tools: `py-spy`, `scalene`, `perf`, and flame graphs
- Memory layout, strides, and cache-aware array design
- SIMD and BLAS/LAPACK backends (OpenBLAS, MKL) and thread configuration
- GPU acceleration with CuPy, Numba CUDA, and JAX
- Writing native extensions with pybind11, nanobind, and Rust (PyO3)
- Free-threaded Python (PEP 703) and the Global Interpreter Lock
- Real-time Linux (PREEMPT_RT) and scheduling for control loops
- Multiprocessing and shared memory for sensor pipelines
- Benchmarking with `pytest-benchmark` and `asv`
- Numerical stability and floating-point accuracy in optimized code