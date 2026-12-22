## Scientific Computing with NumPy, SciPy, and MATLAB


### Overview

Cyber-Physical Systems (CPS) depend on numerical computation: filtering noisy sensors, identifying plant models, designing controllers, simulating dynamics, fitting calibration curves, and analyzing spectra for condition monitoring. Industry 4.0 adds large volumes of telemetry that must be transformed, aggregated, and modeled. Three tools cover most of this work:

- **NumPy** provides the n-dimensional array (`ndarray`) and vectorized operations that underpin the Python scientific stack.
- **SciPy** builds on NumPy with algorithms for signal processing, linear algebra, optimization, integration, interpolation, statistics, and sparse matrices.
- **MATLAB** is a commercial numerical environment with a matrix-first language, extensive toolboxes (Control System, Signal Processing, Simulink), and mature model-based design workflows. **GNU Octave** is a largely compatible open-source alternative, though compatibility is partial.

**Key Points**

- Performance comes from *vectorization*: expressing operations on whole arrays so loops run in compiled code instead of the interpreter.
- Floating-point arithmetic is approximate. Numerical stability, conditioning, and sampling theory matter as much as correct formulas.
- NumPy and SciPy use zero-based indexing and row-major (C) default memory layout. MATLAB uses one-based indexing and column-major (Fortran) layout. Mixing them is a common source of off-by-one and transposition bugs.
- API details, defaults, and function availability vary by library version. Examples assume Python 3.10 or later with NumPy 1.24 or later and SciPy 1.10 or later, and MATLAB R2020b or later. Numerical output is shown rounded and may differ slightly across platforms and BLAS/LAPACK builds.

### Scientific Computing in the CPS Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" font-family="sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Numerical Tools Across the CPS Lifecycle (svg_diagram)</text>
<rect x="30" y="50" width="160" height="110" fill="#fff4e6" stroke="#e8590c" rx="6" />
<text x="110" y="76" text-anchor="middle" font-weight="bold">Model</text>
<text x="110" y="102" text-anchor="middle">System identification</text>
<text x="110" y="122" text-anchor="middle">ODE / state-space</text>
<text x="110" y="142" text-anchor="middle">Curve fitting</text>
<rect x="210" y="50" width="160" height="110" fill="#e6fcf5" stroke="#0ca678" rx="6" />
<text x="290" y="76" text-anchor="middle" font-weight="bold">Design</text>
<text x="290" y="102" text-anchor="middle">Controller synthesis</text>
<text x="290" y="122" text-anchor="middle">Filter design</text>
<text x="290" y="142" text-anchor="middle">Optimization</text>
<rect x="390" y="50" width="160" height="110" fill="#e8f0fe" stroke="#3b5bdb" rx="6" />
<text x="470" y="76" text-anchor="middle" font-weight="bold">Simulate / Test</text>
<text x="470" y="102" text-anchor="middle">Time-domain simulation</text>
<text x="470" y="122" text-anchor="middle">Monte Carlo</text>
<text x="470" y="142" text-anchor="middle">Software-in-the-loop</text>
<rect x="570" y="50" width="160" height="110" fill="#f3f0ff" stroke="#7048e8" rx="6" />
<text x="650" y="76" text-anchor="middle" font-weight="bold">Operate / Analyze</text>
<text x="650" y="102" text-anchor="middle">Spectral analysis</text>
<text x="650" y="122" text-anchor="middle">Anomaly detection</text>
<text x="650" y="142" text-anchor="middle">Predictive maintenance</text>
<line x1="190" y1="105" x2="210" y2="105" stroke="#333" stroke-width="2" />
<line x1="370" y1="105" x2="390" y2="105" stroke="#333" stroke-width="2" />
<line x1="550" y1="105" x2="570" y2="105" stroke="#333" stroke-width="2" />
<rect x="30" y="200" width="700" height="80" fill="#f8f9fa" stroke="#495057" rx="6" />
<text x="380" y="232" text-anchor="middle" font-weight="bold">Shared foundation</text>
<text x="380" y="257" text-anchor="middle">Arrays | Linear algebra | Numerical methods | Signal processing | Visualization</text>
</svg>

### Comparing the Tools

| Aspect | NumPy / SciPy | MATLAB | Octave |
| --- | --- | --- | --- |
| License | Open source (BSD) | Commercial | Open source (GPL) |
| Indexing | 0-based | 1-based | 1-based |
| Default memory order | Row-major (C) | Column-major | Column-major |
| Slice end | Exclusive (`a[0:3]` gives 3 elements) | Inclusive (`a(1:3)` gives 3 elements) | Inclusive |
| Matrix multiply | `A @ B` | `A * B` | `A * B` |
| Element-wise multiply | `A * B` | `A .* B` | `A .* B` |
| Toolboxes | Ecosystem packages | Vendor toolboxes, Simulink | Packages, partial coverage |
| Code generation for embedded | Via other tools (Cython, Numba, custom) | MATLAB Coder, Embedded Coder | Limited |
| Best fit | Data pipelines, ML, integration, automation | Control design, model-based design, legacy workflows | Budget-limited MATLAB-style work |

Python integrates naturally with gateways, databases, web services, and machine learning libraries, while MATLAB and Simulink dominate model-based design and controller code generation in many industrial organizations. Many teams use both, exchanging data through files (`.mat`, `.npy`, CSV, HDF5).

### NumPy Fundamentals

#### The `ndarray`

An `ndarray` is a fixed-type, homogeneous, n-dimensional array stored in contiguous memory (by default). Key attributes are `shape`, `dtype`, `ndim`, `strides`, and `size`.

```python
import numpy as np

a = np.array([[1.0, 2.0, 3.0],
              [4.0, 5.0, 6.0]])
print(a.shape, a.dtype, a.ndim, a.size)
print(a.strides)          # bytes to step along each axis

z = np.zeros((2, 3))
o = np.ones(4, dtype=np.float32)
r = np.arange(0, 10, 2)            # [0 2 4 6 8]
l = np.linspace(0, 1, 5)           # 5 points, endpoints included
I = np.eye(3)
```

**Output**

```text
(2, 3) float64 2 6
(24, 8)
```

The strides `(24, 8)` mean that stepping one row moves 24 bytes (3 elements of 8 bytes) and stepping one column moves 8 bytes, which is the row-major layout.

#### Data Types

| dtype | Size | Use |
| --- | --- | --- |
| `float64` | 8 bytes | Default floating type |
| `float32` | 4 bytes | Memory-limited or GPU and embedded interchange |
| `int16`, `int32`, `int64` | 2, 4, 8 bytes | Raw ADC values, counters |
| `uint8`, `uint16` | 1, 2 bytes | Images, raw registers |
| `bool` | 1 byte | Masks |
| `complex128` | 16 bytes | Spectra, phasors |

Integer arrays wrap on overflow silently:

```python
x = np.array([250], dtype=np.uint8)
print(x + 10)             # wraps modulo 256
```

**Output**

```text
[4]
```

Convert raw integer ADC data to floating point before scaling or averaging. The value $250 + 10 = 260$ becomes $260 \bmod 256 = 4$ in `uint8`. (NumPy 2.x changed some scalar-promotion rules, so mixed-type behavior can vary by version.)

#### Indexing, Slicing, and Masks

```python
a = np.arange(12).reshape(3, 4)
print(a[1, 2])            # single element
print(a[:, 1])            # column 1
print(a[::2, :])          # every other row
print(a[a % 2 == 0])      # boolean mask selects even values
print(a[[0, 2], [1, 3]])  # fancy indexing: elements (0,1) and (2,3)
```

**Output**

```text
6
[1 5 9]
[[ 0  1  2  3]
 [ 8  9 10 11]]
[ 0  2  4  6  8 10]
[ 1 11]
```

Basic slices return **views** (no copy, sharing memory). Boolean masks and fancy indexing return **copies**. Modifying a view modifies the original array, so call `.copy()` when independence is required.

```python
b = a[0, :]
b[0] = 99
print(a[0, 0])            # 99, because b is a view of a
```

#### Vectorization and Broadcasting

Vectorized expressions execute loops in compiled code. **Broadcasting** lets arrays of different shapes combine by virtually stretching size-1 dimensions. Shapes are compared from the trailing axis, and each pair of dimensions must be equal or one of them must be 1.

```python
readings = np.array([[10.0, 20.0, 30.0],
                     [11.0, 21.0, 31.0]])      # shape (2, 3): 2 samples x 3 channels
gain   = np.array([0.1, 0.2, 0.3])             # shape (3,)
offset = np.array([[1.0], [2.0]])              # shape (2, 1)

scaled = readings * gain + offset              # broadcasts to (2, 3)
print(scaled)
```

**Output**

```text
[[2.  5.  9. ]
 [3.1 6.2 11.3]]
```

Compare a Python loop with a vectorized expression:

```python
import time

x = np.random.default_rng(0).random(1_000_000)

t0 = time.perf_counter()
s_loop = 0.0
for v in x:
    s_loop += v * v
t1 = time.perf_counter()
s_vec = np.dot(x, x)
t2 = time.perf_counter()
print(f"loop {t1 - t0:.3f}s  vectorized {t2 - t1:.5f}s")
```

Timings depend on hardware and versions. Vectorized versions are commonly one to two orders of magnitude faster or more [Inference on typical ratio]. Loop-carried dependencies (each iteration needs the previous result) cannot always be vectorized directly, and there `scipy.signal.lfilter`, `np.cumsum`, `numba`, or compiled code are the usual options.

#### Reductions and Statistics

```python
data = np.array([[1.0, 2.0, 3.0],
                 [4.0, 5.0, 6.0]])
print(data.sum(), data.sum(axis=0), data.mean(axis=1))
print(np.std(data, ddof=1))         # sample standard deviation (Bessel's correction)
print(np.percentile(data, [25, 50, 75]))
print(np.nanmean(np.array([1.0, np.nan, 3.0])))   # ignore NaN
```

**Output**

```text
21.0 [5. 7. 9.] [2. 5.]
1.8708286933869707
[2.25 3.5  4.75]
2.0
```

The sample variance uses $N-1$ in the denominator:

$$s^2 = \frac{1}{N-1}\sum_{i=1}^{N}\left(x_i - \bar{x}\right)^2$$

`np.std` and `np.var` default to `ddof=0` (population formula), so pass `ddof=1` for the sample statistic. MATLAB's `std` and `var` default to the sample form ($N-1$), a difference that silently changes results when porting code.

#### Reshaping and Combining

```python
a = np.arange(6)
print(a.reshape(2, 3))
print(a.reshape(-1, 2))                 # infer the first dimension
print(np.concatenate([a, a]).shape)
print(np.vstack([a, a]).shape, np.hstack([a, a]).shape)
print(np.stack([a, a], axis=0).shape)   # new axis
print(a[:, None].shape)                 # add an axis: column vector
```

**Output**

```text
[[0 1 2]
 [3 4 5]]
[[0 1]
 [2 3]
 [4 5]]
(12,)
(2, 6) (12,)
(2, 6)
(6, 1)
```

#### Random Numbers

Use the modern `Generator` API with an explicit seed for reproducible simulations and tests.

```python
rng = np.random.default_rng(seed=42)
noise = rng.normal(loc=0.0, scale=0.5, size=1000)
u = rng.uniform(0, 1, size=5)
idx = rng.choice(100, size=5, replace=False)
```

Global-state functions such as `np.random.seed` still work but are considered legacy. Reproducibility across NumPy versions is guaranteed only for certain bit generators and methods, so pin versions for regulated validation work.

### Linear Algebra

#### Solving Linear Systems

For $A\mathbf{x} = \mathbf{b}$, use a solver instead of explicitly inverting $A$. Inversion is slower and less accurate.

```python
A = np.array([[3.0, 1.0],
              [1.0, 2.0]])
b = np.array([9.0, 8.0])

x = np.linalg.solve(A, b)              # preferred
print(x)
print(np.allclose(A @ x, b))
```

**Output**

```text
[2. 3.]
True
```

The **condition number** $\kappa(A) = \|A\|\,\|A^{-1}\|$ measures sensitivity of the solution to perturbations. A rule of thumb is that roughly $\log_{10}\kappa(A)$ digits of accuracy are lost.

```python
print(np.linalg.cond(A))
H = np.array([[1, 1/2, 1/3], [1/2, 1/3, 1/4], [1/3, 1/4, 1/5]])   # Hilbert matrix
print(np.linalg.cond(H))
```

The Hilbert matrix is famously ill-conditioned, with a 3x3 condition number near 524, growing rapidly with size.

#### Least Squares

Overdetermined systems (more measurements than unknowns), such as sensor calibration, are solved in the least-squares sense:

$$\hat{\mathbf{x}} = \arg\min_{\mathbf{x}} \|A\mathbf{x} - \mathbf{b}\|_2^2$$

The normal equations $A^\top A \hat{\mathbf{x}} = A^\top \mathbf{b}$ square the condition number, so numerically stable factorizations (QR or SVD) are preferred, and `np.linalg.lstsq` uses SVD.

```python
# Calibrate a linear sensor: reference = gain * raw + offset
raw = np.array([100, 200, 300, 400, 500], dtype=float)
ref = np.array([10.2, 19.9, 30.1, 40.2, 49.8])

A = np.column_stack([raw, np.ones_like(raw)])
(gain, offset), residuals, rank, sv = np.linalg.lstsq(A, ref, rcond=None)
print(round(gain, 5), round(offset, 4))
```

**Output**

```text
0.09960 0.1200
```

#### Eigenvalues, SVD, and Decompositions

```python
M = np.array([[2.0, 0.0], [0.0, 3.0]])
w, V = np.linalg.eig(M)
print(w)

X = np.random.default_rng(1).normal(size=(100, 5))
U, s, Vt = np.linalg.svd(X - X.mean(axis=0), full_matrices=False)
explained = s**2 / np.sum(s**2)          # principal component variance fractions
print(explained.round(3).sum())
```

**Output**

```text
[2. 3.]
1.0
```

| Decomposition | Use |
| --- | --- |
| LU | General linear solves |
| Cholesky | Symmetric positive-definite systems (covariance matrices) |
| QR | Least squares, orthogonalization |
| Eigen | Modes, stability of linear systems |
| SVD | Rank, pseudo-inverse, PCA, noise reduction |

The eigenvalues of a discrete-time system matrix $A$ determine stability: the system $\mathbf{x}[k+1] = A\mathbf{x}[k]$ is asymptotically stable when every eigenvalue satisfies $|\lambda_i| < 1$.

```python
A = np.array([[0.9, 0.2],
              [-0.1, 0.8]])
print(np.abs(np.linalg.eigvals(A)).max() < 1)
```

**Output**

```text
True
```

### SciPy

SciPy is organized into subpackages. Import the subpackage you need explicitly, for example `from scipy import signal`.

| Subpackage | Purpose |
| --- | --- |
| `scipy.linalg` | Extended linear algebra (superset of `numpy.linalg`) |
| `scipy.signal` | Filters, spectral analysis, LTI systems |
| `scipy.fft` | Fast Fourier transforms |
| `scipy.optimize` | Root finding, minimization, curve fitting |
| `scipy.integrate` | Numerical integration, ODE solvers |
| `scipy.interpolate` | Interpolation and splines |
| `scipy.stats` | Distributions, statistical tests |
| `scipy.sparse` | Sparse matrices and solvers |
| `scipy.spatial` | Nearest neighbors, geometry |

#### Sampling and the Frequency Domain

The Nyquist-Shannon sampling theorem states that a signal band-limited to $f_{\max}$ can be reconstructed only if the sampling rate satisfies:

$$f_s > 2 f_{\max}$$

Components above $f_s/2$ **alias**, appearing at incorrect lower frequencies. An analog anti-aliasing filter before the ADC is required, and digital filtering cannot remove aliasing after sampling.

The Discrete Fourier Transform of $N$ samples is:

$$X[k] = \sum_{n=0}^{N-1} x[n]\, e^{-j 2\pi kn/N}, \quad k = 0,\dots,N-1$$

The frequency resolution is $\Delta f = f_s / N$, and the FFT computes the DFT in $O(N \log N)$ operations.

```python
import numpy as np
from scipy import fft

fs = 1000.0                                  # sampling rate (Hz)
t = np.arange(0, 1.0, 1 / fs)
signal = 1.0 * np.sin(2 * np.pi * 50 * t) + 0.5 * np.sin(2 * np.pi * 120 * t)
signal += 0.2 * np.random.default_rng(0).normal(size=t.size)

X = fft.rfft(signal * np.hanning(t.size))    # window to reduce spectral leakage
freqs = fft.rfftfreq(t.size, d=1 / fs)
mag = np.abs(X)

peaks = freqs[np.argsort(mag)[-2:]]
print(sorted(peaks))
```

**Output**

```text
[np.float64(50.0), np.float64(120.0)]
```

The printed form of the values varies by NumPy version (`50.0` versus `np.float64(50.0)`). A windowing function reduces **spectral leakage**, which occurs when the signal does not contain an integer number of periods in the record. For amplitude-accurate spectra, apply the window's coherent gain correction. Spectral analysis of vibration signals is the basis of many bearing and gear fault detection methods.

For noisy signals, Welch's method averages periodograms of overlapping segments:

```python
from scipy import signal as sg
f, Pxx = sg.welch(signal, fs=fs, nperseg=256)
print(f[np.argmax(Pxx)])
```

**Output**

```text
50.0
```

#### Digital Filter Design and Application

Digital filters are described by the difference equation:

$$y[n] = \sum_{k=0}^{M} b_k\, x[n-k] - \sum_{k=1}^{N} a_k\, y[n-k]$$

FIR filters have only the $b_k$ terms (always stable, can have exactly linear phase). IIR filters include feedback ($a_k$), reach sharper responses with fewer coefficients, but can be unstable and have nonlinear phase.

```python
from scipy import signal as sg
import numpy as np

fs = 1000.0
# 4th-order Butterworth low-pass, 80 Hz cutoff, as second-order sections (numerically robust)
sos = sg.butter(4, 80, btype="low", fs=fs, output="sos")

t = np.arange(0, 1, 1 / fs)
x = np.sin(2 * np.pi * 10 * t) + 0.5 * np.sin(2 * np.pi * 200 * t)

y_causal = sg.sosfilt(sos, x)          # real-time capable, introduces phase delay
y_zero   = sg.sosfiltfilt(sos, x)      # forward-backward: zero phase, offline only
```

Use second-order sections (`sos`) rather than transfer-function coefficients (`b, a`) for higher-order IIR filters, because high-order polynomial coefficients are numerically fragile. `sosfiltfilt` cannot run in a real-time control loop because it needs future samples, while `sosfilt` can. Filter delay inside a feedback loop reduces phase margin, so validate the loop after adding filtering.

Verify the filter response before deploying:

```python
w, h = sg.sosfreqz(sos, worN=2048, fs=fs)
mag_db = 20 * np.log10(np.abs(h))
idx = np.argmin(np.abs(w - 200))
print(round(mag_db[idx], 1))            # attenuation near 200 Hz
```

For a Butterworth low-pass of order $n$ and cutoff $f_c$, the magnitude response is $|H(f)| = 1/\sqrt{1 + (f/f_c)^{2n}}$, which is $-3$ dB at $f_c$ and rolls off at $20n$ dB per decade.

**Deployment to C.** Filters designed in Python are often deployed as C code. Export the `sos` coefficients and implement a cascaded biquad:

```c
#include <stddef.h>

typedef struct { float b0, b1, b2, a1, a2; float z1, z2; } Biquad;

/* Direct Form II Transposed: robust and compact */
static inline float biquad_step(Biquad *s, float x) {
    float y = s->b0 * x + s->z1;
    s->z1 = s->b1 * x - s->a1 * y + s->z2;
    s->z2 = s->b2 * x - s->a2 * y;
    return y;
}

float filter_cascade(Biquad *stages, size_t n, float x) {
    for (size_t i = 0; i < n; ++i) x = biquad_step(&stages[i], x);
    return x;
}
```

SciPy's `sos` rows are `[b0, b1, b2, a0, a1, a2]` with `a0 = 1`, so map columns carefully. Compare the C output with the Python reference on identical input, since single-precision arithmetic and coefficient quantization can change filter behavior, especially for low cutoffs relative to the sampling rate.

#### Moving Average and Exponential Smoothing

```python
def moving_average(x, n):
    c = np.cumsum(np.insert(x, 0, 0.0))
    return (c[n:] - c[:-n]) / n

def ema(x, alpha):
    y = np.empty_like(x)
    y[0] = x[0]
    for i in range(1, x.size):
        y[i] = alpha * x[i] + (1 - alpha) * y[i - 1]
    return y

x = np.array([10.0, 12.0, 11.0, 30.0, 12.0])
print(moving_average(x, 3).round(2))
```

**Output**

```text
[11 17.67 17.67]
```

The correct printed values from NumPy are `[11. 17.67 17.67]` (the same numbers, formatted by NumPy with aligned decimals). The exponential smoothing recurrence is $y[n] = \alpha x[n] + (1-\alpha) y[n-1]$. `scipy.signal.lfilter([alpha], [1, -(1 - alpha)], x)` vectorizes it (with different initial conditions unless `zi` is set).

#### Curve Fitting and Optimization

```python
import numpy as np
from scipy.optimize import curve_fit, minimize

# Fit a first-order step response: y(t) = K (1 - exp(-t / tau))
def step_response(t, K, tau):
    return K * (1 - np.exp(-t / tau))

t = np.linspace(0, 10, 50)
rng = np.random.default_rng(3)
y = step_response(t, 5.0, 2.0) + rng.normal(0, 0.05, t.size)

popt, pcov = curve_fit(step_response, t, y, p0=[1.0, 1.0])
perr = np.sqrt(np.diag(pcov))
print(popt.round(2), perr.round(3))
```

**Output** (approximate, noise-dependent)

```text
[5.   2.01] [0.012 0.051]
```

`p0` (the initial guess) strongly affects convergence for nonlinear fits. Inspect residuals and the covariance estimate rather than trusting a converged fit blindly.

General minimization:

```python
def cost(p):
    kp, ki = p
    return (kp - 2.0)**2 + 3 * (ki - 0.5)**2 + 0.1 * kp * ki

res = minimize(cost, x0=[1.0, 1.0], method="BFGS")
print(res.x.round(3), res.success)
```

Gradient-based methods find *local* minima. Non-convex problems need multiple starts or global methods (`differential_evolution`, `basinhopping`). For constrained problems use `minimize` with `bounds` and `constraints`, or `scipy.optimize.linprog` and `milp` for linear and mixed-integer programs, which suit scheduling and energy dispatch problems.

Root finding, for example solving a nonlinear sensor equation:

```python
from scipy.optimize import brentq
# Find the temperature where a nonlinear thermistor model equals a target resistance
f = lambda T: 10_000 * np.exp(3950 * (1 / (T + 273.15) - 1 / 298.15)) - 12_500
print(round(brentq(f, 0, 50), 2))
```

The bracketing method `brentq` requires that $f$ changes sign over the interval, and it is robust for monotonic sensor curves.

#### Interpolation

```python
from scipy.interpolate import interp1d, CubicSpline

x = np.array([0, 10, 20, 30, 40.0])
y = np.array([0.0, 4.1, 8.3, 12.2, 16.0])
lin = interp1d(x, y, kind="linear", bounds_error=False, fill_value="extrapolate")
cs = CubicSpline(x, y)
print(float(lin(25)), round(float(cs(25)), 3))

# NumPy alternative for simple 1-D linear interpolation (also used in firmware lookup tables)
print(np.interp(25, x, y))
```

Extrapolation beyond calibration data is unreliable. Prefer clamping or flagging out-of-range values in production. Linear interpolation between $(x_0, y_0)$ and $(x_1, y_1)$ is $y = y_0 + (x - x_0)\dfrac{y_1 - y_0}{x_1 - x_0}$.

#### Numerical Integration and ODE Simulation

Physical systems are modeled by ordinary differential equations (ODEs). A first-order thermal plant with time constant $\tau$, gain $K$, and input $u$ is:

$$\tau \frac{dT}{dt} = -T + K u$$

```python
import numpy as np
from scipy.integrate import solve_ivp

tau, K = 5.0, 2.0

def plant(t, x, u):
    return (-x + K * u) / tau

sol = solve_ivp(plant, t_span=(0, 20), y0=[0.0], args=(1.0,),
                t_eval=np.linspace(0, 20, 5), method="RK45", rtol=1e-8)
print(sol.y[0].round(3))
```

**Output**

```text
[0.    1.146 1.606 1.808 1.907]
```

The analytical solution is $T(t) = K u \left(1 - e^{-t/\tau}\right)$, which approaches $Ku = 2$. Check numerical results against analytical or high-accuracy references where possible.

**Stiff systems** (widely separated time scales, common in chemical processes and power electronics) need implicit solvers such as `Radau`, `BDF`, or `LSODA`. Explicit methods such as `RK45` become inefficient or unstable on stiff problems, because step size is limited by stability rather than accuracy.

A simple explicit Euler step, useful to understand what solvers automate and what firmware often implements:

$$x_{k+1} = x_k + h\, f(t_k, x_k)$$

```python
def euler(f, x0, t0, t1, h, *args):
    n = int(round((t1 - t0) / h))
    x = x0
    for k in range(n):
        x = x + h * f(t0 + k * h, x, *args)
    return x

print(round(euler(plant, 0.0, 0.0, 20.0, 0.1, 1.0), 4))
```

Euler's method has global error $O(h)$ and stability limits that depend on $h$ and system dynamics. For the plant above, stability requires $h < 2\tau = 10$.

#### Control Systems in Python

`scipy.signal` handles basic LTI systems, and the third-party `python-control` package provides a more complete MATLAB-like control toolbox.

```python
from scipy import signal
import numpy as np

# Transfer function G(s) = K / (tau s + 1)
G = signal.TransferFunction([2.0], [5.0, 1.0])
t, y = signal.step(G, T=np.linspace(0, 30, 300))
print(round(y[-1], 3))

# Discretize with zero-order hold at Ts = 0.1 s
Gd = G.to_discrete(dt=0.1, method="zoh")
print(Gd.num.round(4), Gd.den.round(4))
```

Discretization method affects behavior. Zero-order hold matches the behavior of a sample-and-hold DAC driving a continuous plant, whereas Tustin (bilinear) preserves stability and frequency-response shape with frequency warping.

State-space simulation and the discrete-time analog of the ODE example:

$$\mathbf{x}[k+1] = A_d\mathbf{x}[k] + B_d u[k], \qquad y[k] = C\mathbf{x}[k] + D u[k]$$

```python
Ad = np.array([[0.98]]); Bd = np.array([[0.0396]])
C = np.array([[1.0]])
x = np.zeros((1, 1))
for k in range(200):
    x = Ad @ x + Bd * 1.0
print(round(float(C @ x), 3))
```

**Output**

```text
1.981
```

The value approaches the steady state $y_{ss} = C(I - A_d)^{-1}B_d u = 1.98$, matching $K u = 2$ up to rounding of the coefficients.

#### A Discrete PID Loop Simulated in NumPy

```python
import numpy as np

def simulate_pid(kp, ki, kd, setpoint=1.0, dt=0.05, T=20.0, tau=5.0, K=2.0,
                 u_min=-10.0, u_max=10.0):
    n = int(T / dt)
    y = np.zeros(n); u = np.zeros(n)
    integ = 0.0; prev_e = 0.0
    for k in range(1, n):
        e = setpoint - y[k - 1]
        cand = integ + e * dt
        d = (e - prev_e) / dt
        v = kp * e + ki * cand + kd * d
        if u_min <= v <= u_max:          # simple anti-windup: integrate only if unsaturated
            integ = cand
        u[k] = np.clip(v, u_min, u_max)
        y[k] = y[k - 1] + dt * (-y[k - 1] + K * u[k]) / tau
        prev_e = e
    return y, u

y, u = simulate_pid(2.0, 1.0, 0.1)
print(round(y[-1], 3), round(float(y.max()), 3))
```

Output values depend on the gains and plant, and this example uses explicit Euler integration. Use the simulation to compare candidate gains, then validate on hardware or a higher-fidelity model, because plant models omit delays, nonlinearity, saturation dynamics, and sensor noise.

#### Sparse Matrices

```python
from scipy import sparse
from scipy.sparse.linalg import spsolve

n = 5
main = 2.0 * np.ones(n); off = -1.0 * np.ones(n - 1)
A = sparse.diags([off, main, off], [-1, 0, 1], format="csr")   # 1-D Laplacian
b = np.ones(n)
x = spsolve(A, b)
print(A.nnz, x.round(2))
```

**Output**

```text
13 [2.5 4.  4.5 4.  2.5]
```

Sparse formats (CSR, CSC, COO) store only nonzeros, which matters for large networks, finite-difference discretizations, and graph problems. CSR suits row slicing and matrix-vector products, and COO suits construction.

#### Statistics and Anomaly Detection

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(5)
normal_ops = rng.normal(50.0, 2.0, 500)
mu, sigma = normal_ops.mean(), normal_ops.std(ddof=1)

new = np.array([49.5, 51.0, 58.7])
z = (new - mu) / sigma
print((np.abs(z) > 3).tolist())

# Hypothesis test: has the process mean shifted?
before = rng.normal(50.0, 2.0, 100)
after  = rng.normal(51.0, 2.0, 100)
t, p = stats.ttest_ind(before, after, equal_var=False)
print(p < 0.05)
```

**Output** (noise-dependent)

```text
[False, False, True]
True
```

Z-score thresholds assume roughly Gaussian data and a stationary process, which real telemetry often violates (drift, seasonality, regime changes). A common robust alternative uses the median and the median absolute deviation (MAD), $\text{MAD} = \text{median}(|x_i - \text{median}(x)|)$, with `scipy.stats.median_abs_deviation`.

### MATLAB

#### Language Basics

MATLAB treats everything as a matrix and uses one-based indexing with inclusive ranges.

```matlab
a = [1 2 3; 4 5 6];            % 2x3 matrix (semicolon separates rows)
b = a';                        % transpose (conjugate transpose for complex)
c = a * b;                     % matrix multiplication (2x2)
d = a .* a;                    % element-wise multiplication
x = linspace(0, 1, 5);
r = a(2, 3);                   % row 2, column 3 -> 6
col = a(:, 2);                 % entire column 2
last = a(end, end);            % last element
mask = a(a > 2);               % logical indexing
```

**Output** (`c`)

```text
c =
    14    32
    32    77
```

Key syntax differences from NumPy: `end` refers to the last index, `:` ranges are inclusive (`1:3` is `[1 2 3]`), and `'` transposes. Arrays are copied on modification through copy-on-write semantics, unlike NumPy views.

#### Solving Linear Systems and Least Squares

```matlab
A = [3 1; 1 2];
b = [9; 8];
x = A \ b;                     % preferred over inv(A)*b
disp(x')                       % 2 3

% Sensor calibration by least squares
raw = [100 200 300 400 500]';
ref = [10.2 19.9 30.1 40.2 49.8]';
p = [raw, ones(size(raw))] \ ref;    % least-squares for overdetermined systems
gain = p(1); offset = p(2);
```

The backslash operator selects a solver based on matrix structure (triangular, symmetric positive definite, general LU, or least squares via QR for rectangular systems). `polyfit(raw, ref, 1)` gives the same linear fit.

#### Signal Processing and Control Toolbox Workflows

```matlab
fs = 1000;
t = (0:1/fs:1-1/fs)';
x = sin(2*pi*50*t) + 0.5*sin(2*pi*120*t) + 0.2*randn(size(t));

X = fft(x .* hann(numel(x)));
f = (0:numel(x)-1)' * fs / numel(x);
half = 1:numel(x)/2;
plot(f(half), abs(X(half)));
xlabel('Frequency (Hz)'); ylabel('Magnitude');

[b, a] = butter(4, 80/(fs/2));       % normalized cutoff = fc / (fs/2)
y = filtfilt(b, a, x);               % zero-phase filtering (offline)
```

MATLAB's `butter` takes the cutoff normalized to the Nyquist frequency ($f_c / (f_s/2)$), while SciPy accepts `fs=` directly. Forgetting the normalization is a frequent porting error. Requires Signal Processing Toolbox for `butter`, `filtfilt`, and `hann` (availability may vary by release and license).

```matlab
% Control System Toolbox: plant, PID design, closed loop
G = tf(2, [5 1]);                    % G(s) = 2 / (5s + 1)
C = pidtune(G, 'PID');               % automatic PID tuning
T = feedback(C * G, 1);              % closed-loop transfer function
step(T);
info = stepinfo(T);                  % rise time, overshoot, settling time
disp(info.Overshoot)
```

Requires the Control System Toolbox. Automatic tuning provides a starting point, and results should be validated against actuator limits, delays, and disturbance rejection requirements.

#### ODE Solving

```matlab
tau = 5; K = 2; u = 1;
f = @(t, x) (-x + K*u) / tau;
[t, x] = ode45(f, [0 20], 0);
plot(t, x);

% Stiff systems
[t, x] = ode15s(f, [0 20], 0);
```

`ode45` is the non-stiff workhorse, and `ode15s` and `ode23s` address stiff problems, mirroring SciPy's `RK45` and `BDF/Radau` respectively.

#### Scripts, Functions, and Data Exchange

```matlab
function y = clamp(x, lo, hi)
%CLAMP Limit x to the range [lo, hi].
    y = min(max(x, lo), hi);
end
```

Functions defined in files must have the file name matching the function name (local functions may appear in scripts from R2016b onward). Exchange data with Python through open formats:

```matlab
data = table(t, x);
writetable(data, 'signal.csv');
save('signal.mat', 't', 'x', '-v7');     % v7 is readable by SciPy (v7.3 is HDF5-based)
```

```python
from scipy.io import loadmat
m = loadmat("signal.mat")
t = m["t"].ravel()                        # MATLAB column vectors load as 2-D arrays
x = m["x"].ravel()
```

MATLAB `.mat` v7.3 files use HDF5 and require `h5py` or `mat73` in Python rather than `loadmat`. Loaded MATLAB vectors arrive as 2-D arrays with shape `(N, 1)`, so `.ravel()` or `.squeeze()` avoids unintended broadcasting.

#### Simulink and Code Generation

Simulink provides graphical block-diagram modeling and simulation of dynamic systems, and, with MATLAB Coder, Simulink Coder, and Embedded Coder, can generate C code for microcontrollers and PLC targets. Model-in-the-loop, software-in-the-loop, processor-in-the-loop, and hardware-in-the-loop testing form a common verification ladder in automotive and industrial safety workflows. Capabilities, licensing, and supported targets vary by release and product bundle [Unverified for any specific target].

```mermaid
flowchart LR
    A[Requirements] --> B[Plant + controller model]
    B --> C[MIL: simulate in model]
    C --> D[Generate C code]
    D --> E[SIL: run compiled code on host]
    E --> F[PIL: run on target processor]
    F --> G[HIL: real controller, simulated plant]
    G --> H[Deploy to equipment]
```

### Translating Between MATLAB and NumPy/SciPy

| Task | MATLAB | Python (NumPy/SciPy) |
| --- | --- | --- |
| Create array | `[1 2 3]` | `np.array([1, 2, 3])` |
| Range | `0:0.1:1` | `np.arange(0, 1.0001, 0.1)` or `np.linspace(0, 1, 11)` |
| Element `(i,j)` | `A(i,j)` (1-based) | `A[i-1, j-1]` |
| Matrix multiply | `A * B` | `A @ B` |
| Element-wise multiply | `A .* B` | `A * B` |
| Transpose | `A'` | `A.T` |
| Solve `Ax=b` | `A \ b` | `np.linalg.solve(A, b)` |
| Sample std | `std(x)` | `np.std(x, ddof=1)` |
| FFT | `fft(x)` | `scipy.fft.fft(x)` |
| Butterworth | `butter(n, fc/(fs/2))` | `signal.butter(n, fc, fs=fs)` |
| Zero-phase filter | `filtfilt(b, a, x)` | `signal.filtfilt(b, a, x)` |
| Numerical ODE | `ode45` | `solve_ivp(..., method="RK45")` |
| Minimize | `fminunc`, `fmincon` | `scipy.optimize.minimize` |
| Curve fit | `lsqcurvefit` | `scipy.optimize.curve_fit` |
| Load/save | `load`, `save` | `np.load`, `np.save`, `scipy.io.loadmat` |
| Number of elements | `numel(A)` | `A.size` |
| Size | `size(A)` | `A.shape` |

Pitfalls when porting:

- **Indexing and slicing:** off-by-one and inclusive versus exclusive ends.
- **Layout:** `reshape` uses column-major order in MATLAB and row-major in NumPy. Use `order="F"` in NumPy to match.
- **Vector orientation:** MATLAB vectors are usually column or row matrices, while NumPy 1-D arrays have no orientation, so `(N,)` behaves differently from `(N, 1)` in broadcasting.
- **Statistics defaults:** `std` and `var` use `N-1` in MATLAB and `N` in NumPy.
- **Integer arithmetic:** MATLAB saturates integer types on overflow, whereas NumPy wraps.
- **Copy semantics:** NumPy slices are views, and MATLAB slices are copies.

```python
A = np.arange(6).reshape(2, 3, order="F")   # column-major fill, as MATLAB reshape(1:6, 2, 3)
print(A)
```

**Output**

```text
[[0 2 4]
 [1 3 5]]
```

### Numerical Robustness

#### Floating-Point Behavior

Floating-point numbers carry finite precision. With unit roundoff $u$ (about $1.1 \times 10^{-16}$ for double precision and $6.0 \times 10^{-8}$ for single precision), each operation introduces a relative error of at most $u$.

```python
import numpy as np
print(0.1 + 0.2 == 0.3, np.isclose(0.1 + 0.2, 0.3))
print(np.finfo(np.float64).eps, np.finfo(np.float32).eps)

# Catastrophic cancellation
x = 1e-8
print((1 - np.cos(x)) / x**2)              # inaccurate: cos(x) rounds to 1
print(2 * np.sin(x / 2)**2 / x**2)         # stable rewrite, approximately 0.5
```

**Output**

```text
False True
2.220446049250313e-16 1.1920929e-07
0.0
0.5
```

**Summation error** grows with the number of terms. `np.sum` uses pairwise summation, which is more accurate than a naive loop, and `math.fsum` is exact to rounding for lists. In firmware, accumulating float32 values over long runs drifts, so use higher-precision accumulators or Kahan summation.

```python
import math
vals = [0.1] * 10
print(sum(vals), math.fsum(vals))
```

**Output**

```text
0.9999999999999999 1.0
```

#### Special Values

`NaN` propagates through arithmetic, `inf` results from overflow or division by zero, and `NaN != NaN`. Validate input data and use `np.isfinite`, `np.nan_to_num`, or explicit masks.

```python
x = np.array([1.0, np.nan, 3.0])
print(np.mean(x), np.nanmean(x), np.isnan(x).any())
```

**Output**

```text
nan 2.0 True
```

Silently replacing `NaN` with zero in a control or monitoring pipeline can hide failed sensors. Prefer flagging the fault and choosing a defined fail-safe behavior.

#### Time Base and Resampling

Sensor data often has irregular timestamps or gaps. Digital filters and FFTs assume uniform sampling, so resample first.

```python
import numpy as np
t_irreg = np.array([0.00, 0.11, 0.19, 0.32, 0.40])
v_irreg = np.array([1.0, 1.2, 1.1, 1.5, 1.4])
t_uni = np.arange(0.0, 0.40 + 1e-9, 0.1)
v_uni = np.interp(t_uni, t_irreg, v_irreg)
```

Linear resampling low-passes the signal and cannot recover content missing between samples. For downsampling, use `scipy.signal.decimate` or `resample_poly`, which apply an anti-aliasing filter, rather than slicing `x[::k]`.

### Performance

| Technique | Effect | Caveat |
| --- | --- | --- |
| Vectorize with NumPy | Removes interpreter loops | Temporary arrays use memory |
| Preallocate outputs | Avoids repeated reallocation | Requires known size |
| Use `float32` where adequate | Halves memory, faster on some hardware | Reduced precision |
| `np.einsum`, `@`, BLAS-backed ops | Fast dense linear algebra | Threading depends on the BLAS build |
| Avoid `np.append` in loops | Each call copies the array | Collect in a list, convert once |
| Numba, Cython | Compile loop-heavy code | Extra dependency and build complexity |
| Memory-mapped arrays (`np.memmap`) | Work on files larger than RAM | Disk-bound speed |
| Chunked processing | Bounded memory on large telemetry | More code |

```python
# Streaming statistics over a file too large for memory, in chunks
import numpy as np

def chunked_mean(path, dtype="float32", chunk=1_000_000):
    total, count = 0.0, 0
    arr = np.memmap(path, dtype=dtype, mode="r")
    for i in range(0, arr.size, chunk):
        block = arr[i:i + chunk].astype(np.float64)
        total += block.sum()
        count += block.size
    return total / count
```

Profile before optimizing (`timeit`, `cProfile`, `line_profiler`, MATLAB `profile on`). Measured speedups depend on data size, cache behavior, and BLAS threading [Inference on generality].

### Validation and Testing

- **Analytical checks:** compare numerical results with closed-form solutions (for example the first-order step response) using tolerances such as `np.testing.assert_allclose(actual, expected, rtol=1e-6, atol=1e-9)`.
- **Convergence tests:** halve the step size and confirm the error shrinks at the expected order.
- **Invariant tests:** energy conservation, symmetry, stability, and known steady-state values.
- **Cross-tool validation:** run the same design in MATLAB and Python and compare outputs to catch porting errors.
- **Boundary conditions:** empty arrays, single samples, `NaN`, `inf`, and saturated inputs.
- **Reproducibility:** fix random seeds and pin library versions for validation records in regulated environments.

```python
import numpy as np

def test_step_response_matches_analytical():
    from scipy.integrate import solve_ivp
    tau, K = 5.0, 2.0
    t = np.linspace(0, 20, 50)
    sol = solve_ivp(lambda t, x: (-x + K) / tau, (0, 20), [0.0],
                    t_eval=t, rtol=1e-9, atol=1e-12)
    expected = K * (1 - np.exp(-t / tau))
    np.testing.assert_allclose(sol.y[0], expected, rtol=1e-6, atol=1e-8)
```

### Common Pitfalls

- **Inverting matrices explicitly** instead of using `solve` or the backslash operator.
- **Comparing floats with `==`** instead of a tolerance.
- **Aliasing from undersampling** or downsampling by slicing without a low-pass filter.
- **Leaking through unwindowed FFTs** and misreading spectral peaks.
- **Using `filtfilt` in real-time paths**, which needs future samples.
- **Ignoring filter group delay** inside a feedback loop.
- **Integer overflow and silent wraparound** in raw ADC arrays.
- **Unintended views** modified through slices in NumPy.
- **Broadcasting surprises** from `(N,)` versus `(N, 1)` shapes.
- **Fitting with a poor initial guess** and accepting a local minimum.
- **Using explicit solvers on stiff systems.**
- **Extrapolating calibration curves** outside measured ranges.
- **Porting MATLAB code with mismatched defaults** (`std`, normalized cutoff, indexing).
- **Trusting simulation as proof of hardware behavior** without model validation.

### Best Practices Summary

- Vectorize array computations, preallocate outputs, and profile before optimizing.
- Use stable algorithms (`solve`, `lstsq`, `sos` filters, QR and SVD) and inspect condition numbers for sensitive problems.
- Respect sampling theory: anti-alias before the ADC, choose $f_s$ well above twice the highest signal frequency of interest, and resample irregular data before spectral or filter operations.
- Simulate designs first, then validate against analytical results, convergence tests, and (where possible) hardware or higher-fidelity models.
- Fix random seeds, pin library versions, and store the code that produced each result for traceability.
- Keep an explicit convention for units, sampling periods, and vector orientation throughout a codebase.
- When moving between MATLAB and Python, check indexing, defaults, layout, and normalization before comparing results.
- Treat `NaN`, `inf`, and saturated values as data quality signals, and define fail-safe behavior explicitly.
- Compare embedded (C or generated) implementations against the reference model on identical input vectors, including edge cases and quantization effects.

**Conclusion**

NumPy supplies the array foundation, SciPy adds the numerical algorithms for signals, systems, optimization, and statistics, and MATLAB offers a tightly integrated environment for control design, simulation, and code generation. In CPS and Industry 4.0 work, these tools turn raw telemetry into calibrated measurements, validated models, tuned controllers, and diagnostic insight. Reliable results depend on vectorized, numerically stable implementations, respect for sampling and floating-point limits, careful handling of tool differences, and systematic validation against analytical references and hardware behavior.

**Related Topics**

- Time-series analysis and forecasting for condition monitoring
- Kalman filtering and state estimation
- Model predictive control and optimization solvers
- System identification from measured data
- Pandas and Polars for tabular telemetry processing
- Machine learning with scikit-learn and PyTorch for predictive maintenance
- Numba, Cython, and JAX for accelerated numerical code
- Simulink model-based design and hardware-in-the-loop testing
- Python Control Systems Library (`python-control`) and Octave
- Numerical methods for PDEs and finite element analysis