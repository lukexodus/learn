## Sensor Simulation and Noise Modeling


### Scope and Motivation

**Sensor simulation** produces the measurements a physical sensor would report, given the simulated world state. **Noise modeling** is the part that makes those measurements imperfect in the same statistical ways as real hardware: random error, slowly drifting bias, quantization, dropouts, latency, and geometric or photometric distortion.

Ideal sensors hide failure modes. A state estimator, SLAM stack, or perception network tuned on noise-free data usually fails on hardware because its assumptions about measurement quality were never tested. In a digital twin, the noise model is also part of the quantitative claim that the simulation represents the real system.

**Key Points**

- A sensor model is a pipeline: ideal measurement, deterministic distortions, stochastic noise, sampling and quantization, then timing effects and dropouts.
- Datasheets quote **noise densities** (units per $\sqrt{\text{Hz}}$) while simulators typically take **per-sample standard deviations**. Converting between them with the sample rate is the most common source of error.
- Slowly varying errors (bias, drift, fixed-pattern noise) matter more to long-horizon estimation than white noise. They must be state-carrying processes, not independent draws per sample.
- Noise should be injected at the physically correct stage. For example, camera shot noise belongs in linear radiance before tone mapping, and stereo depth noise belongs in disparity.
- Noise parameters should be identified from real data (Allan variance, power spectral density, histograms) and validated by comparing statistics between simulated and real recordings.
- Randomizing noise parameters across episodes improves robustness, but the nominal model should stay a faithful, separately stored baseline.
- Simulator noise features, units, and defaults vary by engine and version, so verify against the documentation of the version in use.

### Sensor Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 470" width="940" height="470" font-family="sans-serif" font-size="13">
<title>Sensor Simulation Pipeline (svg_diagram)</title>
<text x="470" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Sensor Simulation Pipeline (svg_diagram)</text>
<rect x="30" y="50" width="200" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="130" y="78" text-anchor="middle" font-weight="bold" fill="#0d47a1">1. Ground truth</text>
<text x="130" y="98" text-anchor="middle" fill="#0d47a1">physics state, scene, time</text>
<rect x="270" y="50" width="200" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="370" y="78" text-anchor="middle" font-weight="bold" fill="#1b5e20">2. Ideal measurement</text>
<text x="370" y="98" text-anchor="middle" fill="#1b5e20">ray cast, render, kinematics</text>
<rect x="510" y="50" width="200" height="70" rx="8" fill="#fff3e0" stroke="#ef6c00" />
<text x="610" y="78" text-anchor="middle" font-weight="bold" fill="#e65100">3. Deterministic error</text>
<text x="610" y="98" text-anchor="middle" fill="#e65100">scale, misalignment, distortion</text>
<rect x="750" y="50" width="160" height="70" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="830" y="78" text-anchor="middle" font-weight="bold" fill="#4a148c">4. Stochastic noise</text>
<text x="830" y="98" text-anchor="middle" fill="#4a148c">white, bias, drift</text>
<line x1="230" y1="85" x2="268" y2="85" stroke="#555" marker-end="url(#arr2)" />
<line x1="470" y1="85" x2="508" y2="85" stroke="#555" marker-end="url(#arr2)" />
<line x1="710" y1="85" x2="748" y2="85" stroke="#555" marker-end="url(#arr2)" />
<rect x="750" y="190" width="160" height="70" rx="8" fill="#fce4ec" stroke="#ad1457" />
<text x="830" y="218" text-anchor="middle" font-weight="bold" fill="#880e4f">5. Sampling</text>
<text x="830" y="238" text-anchor="middle" fill="#880e4f">ADC, quantize, saturate</text>
<rect x="510" y="190" width="200" height="70" rx="8" fill="#e0f2f1" stroke="#00695c" />
<text x="610" y="218" text-anchor="middle" font-weight="bold" fill="#004d40">6. Timing and faults</text>
<text x="610" y="238" text-anchor="middle" fill="#004d40">latency, jitter, dropout</text>
<rect x="270" y="190" width="200" height="70" rx="8" fill="#fffde7" stroke="#f9a825" />
<text x="370" y="218" text-anchor="middle" font-weight="bold" fill="#e65100">7. Output message</text>
<text x="370" y="238" text-anchor="middle" fill="#5d4037">stamp, frame_id, covariance</text>
<rect x="30" y="190" width="200" height="70" rx="8" fill="#fafafa" stroke="#777" />
<text x="130" y="218" text-anchor="middle" font-weight="bold" fill="#222">8. Consumer</text>
<text x="130" y="238" text-anchor="middle" fill="#222">estimator, perception, control</text>
<line x1="830" y1="120" x2="830" y2="188" stroke="#555" marker-end="url(#arr2)" />
<line x1="750" y1="225" x2="712" y2="225" stroke="#555" marker-end="url(#arr2)" />
<line x1="510" y1="225" x2="472" y2="225" stroke="#555" marker-end="url(#arr2)" />
<line x1="270" y1="225" x2="232" y2="225" stroke="#555" marker-end="url(#arr2)" />
<rect x="30" y="300" width="880" height="140" rx="8" fill="none" stroke="#777" stroke-dasharray="6,4" />
<text x="470" y="325" text-anchor="middle" font-weight="bold" fill="currentColor">Parameter sources (svg_diagram)</text>
<text x="470" y="352" text-anchor="middle" font-size="12" fill="currentColor">Datasheet noise density and range, converted to per-sample values with the sample rate</text>
<text x="470" y="374" text-anchor="middle" font-size="12" fill="currentColor">Allan variance and PSD of static recordings (IMU, encoders, force sensors)</text>
<text x="470" y="396" text-anchor="middle" font-size="12" fill="currentColor">Flat-target and chart captures (camera, depth, lidar range statistics)</text>
<text x="470" y="418" text-anchor="middle" font-size="12" fill="currentColor">Randomization ranges layered on top of the identified nominal model</text>
</svg>

### Noise Fundamentals

#### Random Error Processes

Most sensor errors are composed from a handful of stochastic processes:

| Process | Discrete-time form | Typical manifestation |
| --- | --- | --- |
| White Gaussian noise | $n_k \sim \mathcal{N}(0, \sigma_d^2)$, independent per sample | Thermal and electronic noise, angle/velocity random walk after integration |
| Constant bias | $b$ drawn once per run or power cycle | Turn-on bias, zero offset |
| Random walk | $b_{k+1} = b_k + \sigma_{bd}\, w_k$ | Rate random walk, slow bias drift |
| First-order Gauss-Markov | $x_{k+1} = \phi\, x_k + w_k$ | Bounded, correlated drift (bias instability approximation, GNSS error) |
| Quantization | $q(x) = \Delta \cdot \mathrm{round}(x / \Delta)$ | ADC resolution, encoder counts |
| Outliers and dropouts | Bernoulli events with state-dependent probability | Lidar misses, multipath, packet loss |

A **first-order Gauss-Markov process** is an exponentially correlated, bounded process with stationary variance $\sigma^2$ and correlation time $\tau$. Its exact discretization for step $\Delta t$ is:

$$x_{k+1} = e^{-\Delta t/\tau}\, x_k + w_k, \qquad w_k \sim \mathcal{N}\!\left(0,\ \sigma^2\left(1 - e^{-2\Delta t/\tau}\right)\right)$$

#### Noise Density to Per-Sample Standard Deviation

A continuous white-noise process with one-sided noise density $N$ (units per $\sqrt{\text{Hz}}$), sampled at interval $\Delta t$, has per-sample standard deviation:

$$\sigma_d = \frac{N}{\sqrt{\Delta t}} = N \sqrt{f_s}$$

A random-walk process with density $K$ has a per-sample increment standard deviation:

$$\sigma_{bd} = K \sqrt{\Delta t}$$

These are the same conventions used by common IMU calibration tools. The consequence is that a fixed noise density gives larger per-sample noise at a higher sample rate. A simulator configured with the per-sample value of one rate and then run at another rate changes the effective noise density.

#### Quantization

For a uniform quantizer with step $\Delta$, and a signal that spans many steps, the error is approximately uniform on $[-\Delta/2, \Delta/2]$:

$$\sigma_q^2 = \frac{\Delta^2}{12}, \qquad \sigma_q \approx 0.289\,\Delta$$

For an $n$-bit converter covering $[-R, R]$, $\Delta = 2R / 2^n$. When the signal varies by less than a step (a stationary robot with a coarse sensor), the uniform-error approximation fails and the output is a deterministic staircase.

#### Allan Variance

**Allan variance** characterizes how averaged sensor output stabilizes over averaging time $\tau$. For a rate signal, the Allan deviation $\sigma(\tau)$ shows distinct regions on a log-log plot, and each noise term has a signature:

$$\sigma^2(\tau) \approx \frac{N^2}{\tau} + \frac{2\ln 2}{\pi} B^2 + \frac{K^2 \tau}{3}$$

| Term | Parameter | Slope on log-log plot |
| --- | --- | --- |
| White noise (random walk of integrated quantity) | $N$ | $-1/2$ |
| Bias instability (flicker floor) | $B$ | $0$ |
| Rate random walk | $K$ | $+1/2$ |

The overlapping estimator for a rate signal sampled at $f_s$, using the integrated signal $\theta_k$ and cluster size $m$ (with $\tau = m/f_s$), is:

$$\sigma^2(\tau) = \frac{1}{2\tau^2}\left\langle \left(\theta_{k+2m} - 2\theta_{k+m} + \theta_k\right)^2 \right\rangle_k$$

### Inertial Sensors (IMU)

#### Measurement Model

A gyroscope measures angular velocity in the body frame. An accelerometer measures **specific force**, meaning the non-gravitational acceleration, not coordinate acceleration. With rotation $R_{BW}$ from world to body and gravity vector $g_W$ (for a Z-up world, $g_W = [0, 0, -9.81]^T$):

$$\omega_m = S_g\, \omega + b_g + n_g, \qquad
f_m = S_a\, R_{BW}\left(a_W - g_W\right) + b_a + n_a$$

Here $S_g$ and $S_a$ are matrices capturing scale-factor error and axis misalignment, $b$ is a bias following a random walk, and $n$ is white noise. A stationary, level, ideal accelerometer reads $+9.81$ m/s² along the upward axis. A simulator that reports raw coordinate acceleration (zero at rest) produces a physically wrong IMU, and one that finite-differences velocities amplifies noise and aliasing.

Additional effects used in higher-fidelity models include g-sensitivity of gyros, temperature-dependent bias and scale, vibration rectification, and sensor-to-body lever arm (accelerometer offset from the body origin adds centripetal and tangential terms).

#### Sampling and Aliasing

Real MEMS IMUs integrate internally and apply digital low-pass filtering before output. If a simulator samples the instantaneous physics state at the output rate, high-frequency content aliases. A better pattern is to run physics at an integer multiple of the sensor rate, average or low-pass filter over each output interval, and then add noise.

#### Example: IMU Noise Generator and Allan Deviation Check

```python
import numpy as np

def make_rngs(seed, n):
    """Independent, reproducible RNG streams, one per sensor."""
    return [np.random.Generator(np.random.PCG64(s))
            for s in np.random.SeedSequence(seed).spawn(n)]

class GyroNoise:
    """Online gyro model: scale/misalignment + random-walk bias + white noise."""
    def __init__(self, fs, noise_density, bias_rw_density, bias_init_std,
                 rng, scale_std=0.0):
        self.dt = 1.0 / fs
        self.sigma_n = noise_density / np.sqrt(self.dt)       # [rad/s] per sample
        self.sigma_b = bias_rw_density * np.sqrt(self.dt)     # [rad/s] per step
        self.rng = rng
        self.bias = rng.normal(0.0, bias_init_std, 3)
        self.S = np.eye(3) + rng.normal(0.0, scale_std, (3, 3))  # fixed per unit

    def measure(self, omega_true):
        self.bias += self.rng.normal(0.0, self.sigma_b, 3)
        return (self.S @ omega_true + self.bias
                + self.rng.normal(0.0, self.sigma_n, 3))

def simulate_static_gyro(fs, duration_s, N, K, rng):
    """Vectorized offline generation of one stationary gyro axis."""
    n, dt = int(fs * duration_s), 1.0 / fs
    white = rng.normal(0.0, N / np.sqrt(dt), n)
    bias = np.cumsum(rng.normal(0.0, K * np.sqrt(dt), n))
    return white + bias

def allan_deviation(x, fs, m_list):
    """Overlapping Allan deviation of a rate signal sampled at fs."""
    theta = np.concatenate(([0.0], np.cumsum(x) / fs))
    taus, adev = [], []
    for m in m_list:
        if 2 * m >= len(theta):
            break
        tau = m / fs
        d = theta[2*m:] - 2.0 * theta[m:-m] + theta[:-2*m]
        adev.append(np.sqrt(0.5 * np.mean(d**2)) / tau)
        taus.append(tau)
    return np.array(taus), np.array(adev)

rng, = make_rngs(seed=7, n=1)
fs, N, K = 100.0, 2.0e-4, 2.0e-5       # N [rad/s/sqrt(Hz)], K [rad/s^2/sqrt(Hz)]
x = simulate_static_gyro(fs, duration_s=7200, N=N, K=K, rng=rng)
m_list = np.unique(np.logspace(0, 4.5, 30).astype(int))
taus, adev = allan_deviation(x, fs, m_list)

for t in (1.0, 17.0, 100.0):
    i = np.argmin(np.abs(taus - t))
    theory = np.sqrt(N**2 / taus[i] + K**2 * taus[i] / 3.0)
    print(f"tau={taus[i]:7.2f}s  simulated={adev[i]:.2e}  theory={theory:.2e}")
```

**Output** (expected values from the analytic model; empirical estimates scatter around them, especially at large $\tau$)

```text
tau=   1.00s  simulated=~2.0e-04  theory=2.00e-04
tau=  17.00s  simulated=~6.8e-05  theory=6.80e-05
tau= 100.00s  simulated=~1.2e-04  theory=1.17e-04
```

The curve has a minimum near $\tau = \sqrt{3}\,N/K \approx 17$ s, where the random-walk term begins to dominate the white-noise term. A recovered curve that deviates from the configured model signals a unit or rate-conversion mistake.

#### Gazebo (SDFormat) IMU Noise

```xml
<sensor name="imu_sensor" type="imu">
  <always_on>1</always_on>
  <update_rate>200</update_rate>
  <topic>imu</topic>
  <imu>
    <angular_velocity>
      <x>
        <noise type="gaussian">
          <mean>0.0</mean>
          <stddev>2.8e-3</stddev>
          <bias_mean>1.0e-3</bias_mean>
          <bias_stddev>2.0e-4</bias_stddev>
        </noise>
      </x>
      <!-- repeat for y and z -->
    </angular_velocity>
    <linear_acceleration>
      <x>
        <noise type="gaussian">
          <mean>0.0</mean>
          <stddev>2.0e-2</stddev>
          <bias_mean>0.05</bias_mean>
          <bias_stddev>0.01</bias_stddev>
        </noise>
      </x>
      <!-- repeat for y and z -->
    </linear_acceleration>
  </imu>
</sensor>
```

In SDFormat, `stddev` is the per-sample standard deviation, not a density, and `bias_mean`/`bias_stddev` describe a bias sampled once at sensor start. Supported noise types include `none`, `gaussian`, and `gaussian_quantized`, and newer SDFormat versions add dynamic-bias parameters. Exact semantics can vary by Gazebo and SDFormat version.

### Cameras

#### Photon-Transfer Noise Model

Camera noise arises mainly from photon shot noise (Poisson), sensor read noise, dark current, and fixed-pattern variation. Working in electrons:

$$e = \mathrm{Poisson}\big(\mu_e\, (1 + \eta_{\text{PRNU}})\big) + \mathcal{N}\!\left(0, \sigma_r^2\right) + d_{\text{DSNU}}$$

Here $\mu_e$ is the expected electron count from the scene, $\eta_{\text{PRNU}}$ is the photo-response non-uniformity (a fixed per-pixel gain error), $\sigma_r$ is read noise in electrons, and $d_{\text{DSNU}}$ is dark-signal non-uniformity (a fixed per-pixel offset). Converting to digital numbers (DN) with conversion gain $K$ (DN per electron), the variance is signal-dependent, which is **heteroscedastic** noise:

$$\sigma^2_{DN}(\mu_{DN}) = K\, \mu_{DN} + K^2 \sigma_r^2$$

This is a straight line in variance versus mean, and fitting it to flat-field captures at several exposure levels recovers $K$ and $\sigma_r$.

#### Deterministic Image Effects

| Effect | Model | Notes |
| --- | --- | --- |
| Lens distortion | Brown-Conrady radial and tangential | See equations below |
| Vignetting | Radial intensity falloff, for example $\cos^4\theta$ law | Often baked into a flat-field gain map |
| Rolling shutter | Row $i$ exposed at $t_0 + i\, t_{\text{line}}$ | Needs per-row pose, or an angular-velocity warp approximation |
| Motion blur | Integrate over exposure window | Costly to render, often approximated |
| Exposure and gain | $I = g \cdot t_{\text{exp}} \cdot L$ | Auto-exposure dynamics matter for perception tests |
| Tone mapping and gamma | Nonlinear encoding after the sensor | Noise belongs before this stage |

With normalized image coordinates $(x, y)$ and $r^2 = x^2 + y^2$, the Brown-Conrady distortion used by common calibration toolkits is:

$$\begin{aligned}
x_d &= x\,(1 + k_1 r^2 + k_2 r^4 + k_3 r^6) + 2 p_1 x y + p_2 (r^2 + 2x^2) \\
y_d &= y\,(1 + k_1 r^2 + k_2 r^4 + k_3 r^6) + p_1 (r^2 + 2y^2) + 2 p_2 x y
\end{aligned}$$

#### Example: Camera Noise Stage

```python
import numpy as np

class CameraNoise:
    """Adds physically ordered noise to a *linear* image in [0, 1]."""
    def __init__(self, shape, rng, full_well_e=12000.0, read_noise_e=3.0,
                 prnu_std=0.01, dsnu_e=2.0, bits=10):
        self.rng = rng
        self.full_well = full_well_e
        self.read_noise = read_noise_e
        self.bits = bits
        # Fixed-pattern terms are drawn ONCE per sensor instance, not per frame.
        self.prnu = 1.0 + rng.normal(0.0, prnu_std, shape)
        self.dsnu = rng.normal(0.0, dsnu_e, shape)

    def __call__(self, linear_img):
        mu_e = np.clip(linear_img, 0.0, 1.0) * self.full_well * self.prnu
        e = self.rng.poisson(np.maximum(mu_e, 0.0)).astype(np.float64)
        e += self.dsnu + self.rng.normal(0.0, self.read_noise, e.shape)
        max_dn = 2**self.bits - 1
        dn = e / self.full_well * max_dn
        return np.clip(np.round(dn), 0, max_dn).astype(np.uint16)

rng = np.random.default_rng(1)
cam = CameraNoise((480, 640), rng)
flat = np.full((480, 640), 0.25)             # uniform grey patch (linear)
frames = np.stack([cam(flat) for _ in range(50)]).astype(np.float64)
print("mean DN:", frames.mean())
print("temporal std (mean over pixels):", frames.std(axis=0).mean())
print("spatial std of per-pixel mean:  ", frames.mean(axis=0).std())
```

**Output** (representative; stochastic)

```text
mean DN: ~255.8
temporal std (mean over pixels): ~3.3
spatial std of per-pixel mean:   ~2.9
```

The temporal term is dominated by shot noise at this signal level (about $\sqrt{3000}$ electrons, scaled to DN), and the spatial term reflects the fixed PRNU and DSNU patterns. Separating temporal from fixed-pattern statistics this way is also how real sensors are characterized. If the simulator renders already gamma-encoded images, linearize before applying this stage and re-encode afterward.

#### Gazebo Camera Noise

```xml
<sensor name="camera" type="camera">
  <update_rate>30</update_rate>
  <camera>
    <horizontal_fov>1.047</horizontal_fov>
    <image><width>640</width><height>480</height><format>R8G8B8</format></image>
    <clip><near>0.1</near><far>100</far></clip>
    <noise>
      <type>gaussian</type>
      <mean>0.0</mean>
      <stddev>0.007</stddev>
    </noise>
  </camera>
</sensor>
```

This built-in model adds signal-independent Gaussian noise to pixel values. Units depend on the image format and implementation, so verify against your Gazebo version. For signal-dependent noise, rolling shutter, or fixed-pattern effects, post-process the rendered image in the bridge or in a custom node.

### Depth Cameras and Stereo

#### Disparity-Domain Noise

For a stereo pair with focal length $f$ (pixels) and baseline $B$, depth is $z = fB/d$ for disparity $d$. If the matching algorithm has disparity error $\sigma_d$, first-order error propagation gives:

$$\sigma_z \approx \left|\frac{\partial z}{\partial d}\right| \sigma_d = \frac{z^2}{fB}\,\sigma_d$$

Depth error therefore grows **quadratically** with distance. Adding constant Gaussian noise directly to depth misrepresents this behavior, and noise in the disparity domain reproduces it automatically.

Other depth-sensor error sources include structured-light and time-of-flight multipath, missing returns on dark, glossy, or transparent surfaces, edge "flying pixels," and invalid regions from occlusion between projector and camera.

#### Example: Stereo-Style Depth Corruption

```python
import numpy as np

def stereo_depth_noise(depth_m, f_px, baseline_m, rng,
                       sigma_disp_px=0.1, min_disp_px=0.5,
                       edge_dropout=0.3, edge_thresh_m=0.15):
    valid = np.isfinite(depth_m) & (depth_m > 0)
    disp = np.where(valid, f_px * baseline_m / np.where(valid, depth_m, 1.0), 0.0)
    disp_noisy = disp + rng.normal(0.0, sigma_disp_px, depth_m.shape)
    ok = valid & (disp_noisy > min_disp_px)             # too-small disparity = invalid
    out = np.where(ok, f_px * baseline_m / np.where(ok, disp_noisy, 1.0), np.nan)

    # Depth discontinuities: randomly invalidate pixels next to large jumps.
    gx = np.abs(np.diff(depth_m, axis=1, prepend=depth_m[:, :1]))
    gy = np.abs(np.diff(depth_m, axis=0, prepend=depth_m[:1, :]))
    edges = (gx > edge_thresh_m) | (gy > edge_thresh_m)
    drop = edges & (rng.random(depth_m.shape) < edge_dropout)
    out[drop] = np.nan
    return out

rng = np.random.default_rng(3)
z = np.full((100, 100), 2.0); z[:, 50:] = 6.0           # a near wall and a far wall
noisy = stereo_depth_noise(z, f_px=600.0, baseline_m=0.1, rng=rng)
for zt, cols in ((2.0, slice(0, 45)), (6.0, slice(55, 100))):
    seg = noisy[:, cols]
    print(f"true z={zt} m: std={np.nanstd(seg):.3f} m "
          f"(first-order prediction {zt**2/(600*0.1)*0.1:.3f} m)")
```

**Output** (representative; stochastic)

```text
true z=2.0 m: std=~0.007 m (first-order prediction 0.007 m)
true z=6.0 m: std=~0.060 m (first-order prediction 0.060 m)
```

The error at 6 m is roughly nine times the error at 2 m, matching the $z^2$ dependence.

### LiDAR

#### Error Sources

A simulated lidar typically casts rays against scene geometry, so the ideal range is the hit distance. Realistic behavior needs further modeling:

- **Range noise:** Gaussian with $\sigma_r$ that may grow with range or depend on target reflectivity.
- **Dropouts:** Returns lost at grazing incidence, on low-reflectivity or specular surfaces, in rain or fog, or beyond range limits.
- **Intensity:** Depends on reflectivity, range, and incidence angle, and is an input to many perception pipelines.
- **Beam divergence and mixed pixels:** One beam footprint straddling two surfaces yields spurious intermediate ranges at edges.
- **Motion distortion:** Rotating lidars acquire beams sequentially over one revolution. Simulators that cast all rays at a single instant omit this unless it is modeled explicitly, and behavior varies by engine.
- **Angular error:** Jitter or miscalibration in beam angles, and extrinsic miscalibration relative to the body frame.
- **Multiple returns and crosstalk:** Present on some hardware.

A common heuristic for dropout probability uses the incidence cosine $\cos\alpha$ and surface reflectivity $\rho$:

$$p_{\text{drop}} \approx p_0 + c_1\,(1 - \cos\alpha)^{4} + c_2\,(1 - \rho)$$

[Inference] This functional form is a plausible engineering heuristic rather than a physical law, so fit its coefficients to real captures.

#### Example: Range Corruption

```python
import numpy as np

def corrupt_ranges(ranges, cos_incidence, reflectivity, rng,
                   sigma0=0.01, sigma_slope=0.001,
                   r_min=0.1, r_max=100.0,
                   p0=0.002, c1=0.5, c2=0.1):
    """Returns noisy ranges; invalid returns follow ROS LaserScan conventions."""
    sigma = sigma0 + sigma_slope * ranges
    noisy = ranges + rng.normal(0.0, 1.0, ranges.shape) * sigma

    p_drop = np.clip(p0 + c1 * (1.0 - cos_incidence) ** 4
                     + c2 * (1.0 - reflectivity), 0.0, 1.0)
    dropped = rng.random(ranges.shape) < p_drop

    out = noisy.copy()
    out[noisy > r_max] = np.inf        # out of range: +inf
    out[noisy < r_min] = -np.inf       # too close: -inf
    out[dropped] = np.nan              # erroneous or missing: NaN
    return out

rng = np.random.default_rng(5)
n = 360
true_r = rng.uniform(1.0, 30.0, n)
cos_a = rng.uniform(0.05, 1.0, n)
refl = rng.uniform(0.1, 0.9, n)
scan = corrupt_ranges(true_r, cos_a, refl, rng)
print("fraction invalid:", np.mean(~np.isfinite(scan)))
print("rms error (valid):", np.sqrt(np.mean((scan[np.isfinite(scan)]
      - true_r[np.isfinite(scan)])**2)))
```

**Output** (representative; stochastic)

```text
fraction invalid: ~0.08
rms error (valid): ~0.025
```

The invalid-value conventions above follow the ROS convention for laser scans (positive infinity for out of range, negative infinity for too close, NaN for erroneous). Verify what your consumers expect.

#### Gazebo Lidar Noise

```xml
<sensor name="lidar" type="gpu_lidar">
  <update_rate>10</update_rate>
  <topic>scan</topic>
  <lidar>
    <scan>
      <horizontal>
        <samples>720</samples>
        <min_angle>-3.14159</min_angle>
        <max_angle>3.14159</max_angle>
      </horizontal>
    </scan>
    <range><min>0.1</min><max>30.0</max><resolution>0.01</resolution></range>
    <noise>
      <type>gaussian</type>
      <mean>0.0</mean>
      <stddev>0.01</stddev>
    </noise>
  </lidar>
</sensor>
```

The built-in Gaussian model applies uniform range noise. Range-dependent noise, reflectivity-driven dropouts, and mixed pixels need custom post-processing or a custom sensor plugin.

### Positioning and Navigation Sensors

#### GNSS

GNSS position error is dominated by slowly varying, correlated components (atmospheric delay, ephemeris error, multipath) on top of white receiver noise. A common simulation model is:

$$p_m = p_{\text{true}} + e_{\text{GM}} + n_{\text{white}}$$

where $e_{\text{GM}}$ is a Gauss-Markov process with correlation time of tens to hundreds of seconds for standalone positioning. Parameters vary widely with receiver, constellation, sky view, and correction mode (standalone, differential, RTK), so identify them from field logs.

```python
import numpy as np

class GaussMarkov3:
    def __init__(self, sigma, tau_s, dt, rng):
        self.phi = np.exp(-dt / tau_s)
        self.sigma_w = sigma * np.sqrt(1.0 - self.phi**2)
        self.rng = rng
        self.x = rng.normal(0.0, sigma, 3)      # start in stationary distribution

    def step(self):
        self.x = self.phi * self.x + self.rng.normal(0.0, self.sigma_w, 3)
        return self.x

class GnssSim:
    def __init__(self, rng, dt=0.1, sigma_gm=(1.5, 1.5, 3.0), tau_s=300.0,
                 sigma_white=0.3, outage_prob=0.0, outage_len_s=5.0):
        self.rng, self.dt = rng, dt
        self.gm = [GaussMarkov3(s, tau_s, dt, rng) for s in sigma_gm]
        self.sigma_white = sigma_white
        self.outage_prob, self.outage_steps = outage_prob, int(outage_len_s / dt)
        self.outage_left = 0

    def measure(self, p_true):
        if self.outage_left > 0:
            self.outage_left -= 1
            return None
        if self.rng.random() < self.outage_prob:
            self.outage_left = self.outage_steps
            return None
        bias = np.array([g.step()[i] for i, g in enumerate(self.gm)])
        return p_true + bias + self.rng.normal(0.0, self.sigma_white, 3)
```

Each axis uses its own Gauss-Markov process, with larger vertical error than horizontal, which is typical of GNSS geometry. A returned `None` represents an outage that the estimator must handle by coasting on inertial data.

#### Wheel and Joint Encoders

- **Quantization:** Position resolution of $2\pi / \text{CPR}$ per count (counts per revolution, times any quadrature multiplier), producing a staircase that interacts badly with naive differentiation to get velocity.
- **Velocity estimation:** Differencing quantized positions yields noise of order $\Delta / \Delta t$, so model the estimator the real firmware uses (fixed-window difference, period measurement, or filter).
- **Slip and backlash:** Wheel odometry error from slip is a function of terrain and acceleration, not a zero-mean noise. Model it as a state-dependent scale-factor and heading disturbance.
- **Absolute encoders:** Add offset error from mounting and a periodic error with period tied to the encoder's resolution cycle.

#### Other Sensors

| Sensor | Key error terms to model |
| --- | --- |
| Magnetometer | Hard-iron offset, soft-iron distortion matrix, local field disturbances near motors and cables |
| Barometer | Slow drift with weather, temperature sensitivity, pressure transients from rotor wash |
| Force/torque | Axis cross-talk matrix, temperature drift, creep, bias after overload |
| Contact/tactile | Threshold hysteresis, debounce, false triggering from vibration |
| Current/voltage | Gain and offset error, ADC quantization, sampling aliasing against PWM |

### Timing, Latency, and Dropouts

Timing imperfections often cause more estimator failures than amplitude noise. Aspects to model:

- **Fixed latency:** Delay between the physical event and the message availability (exposure plus readout plus processing plus transport).
- **Jitter:** Variation in the delay. A common distribution is a fixed offset plus a non-negative random component.
- **Timestamp semantics:** Whether the header stamp marks the start of exposure, mid-exposure, end of readout, or message arrival. Estimators that fuse multiple sensors depend on this being correct, so a simulator should let you set a timestamp offset (time-offset error) separately from the true latency.
- **Rate error and drift:** Sensor clocks run at slightly different rates from the host clock.
- **Message loss and reordering:** Particularly for best-effort transports.

```python
import heapq
import itertools
import numpy as np

class DelayChannel:
    """Delivers samples after latency + jitter. Preserves true measurement time."""
    def __init__(self, latency_s, jitter_std_s, drop_prob, rng):
        self.latency, self.jitter = latency_s, jitter_std_s
        self.drop_prob, self.rng = drop_prob, rng
        self._heap, self._tie = [], itertools.count()

    def push(self, t_meas, sample):
        if self.rng.random() < self.drop_prob:
            return
        delay = self.latency + abs(self.rng.normal(0.0, self.jitter))
        heapq.heappush(self._heap, (t_meas + delay, next(self._tie), t_meas, sample))

    def pop_ready(self, t_now):
        out = []
        while self._heap and self._heap[0][0] <= t_now:
            t_arrive, _, t_meas, sample = heapq.heappop(self._heap)
            out.append((t_arrive, t_meas, sample))
        return out   # arrival time vs. measurement stamp differ by design
```

Because the heap orders by arrival time, jitter can reorder samples relative to their measurement times, as on real transports. Consumers that assume monotonic stamps will expose their own bugs here.

### Message Conventions and Covariance

Messages carry both the measurement and the sensor's claimed uncertainty. In ROS 2 the standard IMU message provides row-major $3\times3$ covariance arrays for orientation, angular velocity, and linear acceleration, where a first element of $-1$ signals that the covariance is unknown. The covariance should describe the **per-sample** variance of what is published, which is $\sigma_d^2$ on the diagonal for white noise:

```python
from sensor_msgs.msg import Imu

def fill_imu_covariance(msg: Imu, gyro_sigma_d: float, accel_sigma_d: float):
    gv, av = gyro_sigma_d ** 2, accel_sigma_d ** 2
    msg.angular_velocity_covariance = [gv, 0.0, 0.0, 0.0, gv, 0.0, 0.0, 0.0, gv]
    msg.linear_acceleration_covariance = [av, 0.0, 0.0, 0.0, av, 0.0, 0.0, 0.0, av]
    return msg
```

Sensor topics are typically published with a best-effort, shallow-queue QoS profile in ROS 2 (the `SensorDataQoS` preset). A simulation that publishes reliably with deep queues masks message-loss behavior that the real deployment will exhibit.

### Reproducibility and Performance

- **Seeding:** Derive independent streams per sensor from one master seed (for example with `SeedSequence.spawn`), so adding a sensor does not perturb the noise sequence of the others, and experiments are repeatable.
- **Fixed-pattern terms:** Draw once per sensor instance and store, so repeated runs of the same virtual unit share the same pattern.
- **Determinism under parallelism:** Multi-threaded or GPU noise generation may not reproduce bit-for-bit across hardware or driver versions. [Unverified] Specific guarantees depend on the engine and RNG implementation, so test rather than assume.
- **Cost control:** Apply noise on the GPU for images and point clouds, vectorize across environments in batched RL training, and lower the update rate of expensive sensors rather than their fidelity where the consumer allows.
- **Ground-truth isolation:** Keep noise-free ground-truth topics separate from the autonomy stack's inputs, and verify the stack cannot subscribe to them accidentally.

### Parameter Identification and Validation

```mermaid
flowchart TD
    A["Collect real logs: static, slow, dynamic"] --> B["Estimate parameters: Allan variance, PSD, histograms, flat-field stats"]
    B --> C["Configure simulator noise model and timing"]
    C --> D["Replay matching scenario in simulation"]
    D --> E["Compare statistics: Allan curve, PSD, distribution tests"]
    E -->|"mismatch"| B
    E -->|"match"| F["Freeze nominal model"]
    F --> G["Add randomization ranges as separate layer"]
    G --> H["Test estimator and perception stack"]
    H --> I["Check estimator consistency: NEES, NIS"]
    I -->|"inconsistent"| B
```

#### Identification Procedures

| Sensor | Data to collect | Analysis |
| --- | --- | --- |
| IMU | Hours of stationary data at the target rate and temperature | Allan deviation for $N$, $B$, $K$. Mean for turn-on bias. Multi-orientation tests for scale and misalignment |
| Camera | Flat, evenly lit target at several exposure levels. Dark frames with the lens capped | Photon-transfer curve for $K$ and $\sigma_r$. Temporal vs spatial variance for PRNU/DSNU |
| Depth/stereo | Planar target at several distances | Plane-fit residual vs range, fill rate vs surface type |
| Lidar | Flat wall at several ranges and incidence angles. Surfaces of varied reflectivity | Range residual std vs range, dropout rate vs angle and reflectivity |
| GNSS | Long static session at a surveyed point | Error time series, autocorrelation for $\tau$, outage statistics |
| Encoders | Constant-speed motion and stationary periods | Quantization step, velocity-estimate noise, backlash from direction reversals |

#### Statistical Comparison

```python
import numpy as np
from scipy import signal, stats

def compare_noise(real, sim, fs):
    """Compare marginal distribution and spectrum of real vs simulated residuals."""
    real = real - np.mean(real)
    sim = sim - np.mean(sim)
    ks = stats.ks_2samp(real, sim)
    f_r, p_r = signal.welch(real, fs=fs, nperseg=4096)
    f_s, p_s = signal.welch(sim, fs=fs, nperseg=4096)
    log_psd_gap = np.mean(np.abs(np.log10(p_r[1:]) - np.log10(p_s[1:])))
    return {"ks_stat": ks.statistic, "ks_pvalue": ks.pvalue,
            "mean_abs_log10_psd_gap": log_psd_gap}
```

A KS test checks only the marginal distribution, so a model with the right variance but wrong temporal correlation passes it. Always compare the power spectrum or Allan curve as well. With large sample counts, tiny differences give small p-values, so judge the effect size (the KS statistic and PSD gap), not only significance.

#### Estimator Consistency and Model Mismatch

Run the estimator on simulated data and check its **normalized estimation error squared (NEES)** and **normalized innovation squared (NIS)**. These compare the filter's reported covariance to its actual errors and should follow chi-squared statistics when the filter is consistent. Two cautions apply:

- If the estimator and the simulator share the identical noise model, the test only verifies implementation, not robustness. Add unmodeled effects in the simulator (extra bias drift, colored noise, outliers, timestamp offsets) to probe sensitivity.
- Randomize noise parameters around the identified nominal values (for example, log-uniform scaling of $\sigma$ per episode, and fresh bias draws), so the downstream system does not overfit one noise realization.

### Simulator Support

| Engine | Built-in sensor features | Practical notes |
| --- | --- | --- |
| Gazebo (Gz Sim) | `<noise>` elements per sensor and per channel. Types `none`, `gaussian`, `gaussian_quantized`. Camera, depth, lidar, IMU, GNSS, contact, force-torque and others | Parameters are per-sample. Richer effects need plugins or bridge-side post-processing. Plugin and sensor names vary by release |
| MuJoCo | Sensor section (joint, site, frame, force/torque, IMU-like accelerometer and gyro, rangefinder, touch). A `noise` attribute holds a standard deviation per sensor | [Unverified] Whether the engine applies stored noise during stepping or leaves it to the user depends on version, so confirm in the documentation and otherwise add noise in the control loop |
| Isaac Sim / Isaac Lab | Cameras with annotators, RTX lidar, IMU, contact and other sensors | Built-in noise options are version-dependent. Commonly, noise is added by post-processing annotator outputs or via randomization utilities |

Whatever the engine, check three things before trusting a sensor: the output units and frame, whether noise is applied before or after quantization and filtering, and whether the sensor update runs on the physics clock or a separate clock.

### Common Pitfalls

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Estimator tuned in simulation diverges on hardware | Noise too small, missing bias drift, or no latency in the simulator | Identify parameters from real data, add bias random walk and timing effects |
| Simulated IMU noise changes when sample rate changes | Per-sample $\sigma$ held fixed instead of density | Convert from noise density with $\sigma_d = N/\sqrt{\Delta t}$ |
| Allan curve shows no random-walk region | Bias modeled as a constant or as per-sample white noise | Use a random-walk or Gauss-Markov bias state |
| Stationary accelerometer reads zero | Simulator reports coordinate acceleration, not specific force | Add the gravity term and rotate into the body frame |
| Static noise pattern appears to flicker between frames | Fixed-pattern noise redrawn each frame | Draw PRNU/DSNU once per sensor instance |
| Image noise looks wrong after tone mapping | Noise added in gamma-encoded space | Add noise in linear radiance, then encode |
| Depth error is constant with range | Noise added in depth instead of disparity | Perturb disparity and invert, or scale $\sigma$ with $z^2$ |
| Lidar scans never show distortion while moving | All rays cast at a single instant | Interpolate sensor pose per beam time |
| Fusion filter rejects measurements intermittently | Timestamp semantic mismatch or jitter-induced reordering | Test explicit time-offset parameters and out-of-order delivery |
| Covariance in message disagrees with actual noise | Covariance filled with density or wrong units | Publish per-sample variance in the message's units |
| Different results across runs of the same seed | Shared RNG across sensors, or nondeterministic parallel generation | Use one spawned stream per sensor, test determinism |
| Quantized encoder velocity looks noisy | Naive differentiation of counts | Model the firmware's actual velocity estimator |

### Practical Workflow

1. Enumerate the sensors and the downstream consumers, and decide which error terms matter to each consumer (for example, bias drift for an inertial estimator, range-dependent depth error for mapping).
2. Start from datasheet values converted to per-sample units, so the first simulation is plausible.
3. Record real static and dynamic data, identify parameters, and replace datasheet guesses with measured values.
4. Implement noise at the physically correct pipeline stage, with state-carrying processes for bias and drift.
5. Add timing behavior (latency, jitter, drops, timestamp offsets) explicitly and configure it separately from amplitude noise.
6. Validate with distribution, spectrum, and Allan comparisons against real data, and with estimator consistency checks.
7. Freeze the nominal model, then layer randomization ranges on top for robustness testing and sim-to-real transfer.
8. Version the noise configuration together with the robot model and simulator, and pin tool versions in CI because built-in noise behavior can change between releases.

**Conclusion**

Credible sensor simulation is a modeling discipline, not a switch that adds Gaussian noise. The essential elements are a pipeline that places each error at the correct physical stage, parameters converted correctly between datasheet densities and per-sample values, state-carrying bias and drift processes, explicit timing and dropout behavior, and parameters identified from real recordings. Validation against real data, including spectra, Allan curves, and estimator consistency, determines whether the model supports the digital twin's claims. Simulator-specific noise features and units differ by engine and version, so confirm behavior against current documentation and keep an independent check in the test suite.

**Related Topics**

- Allan variance and power spectral density estimation in depth
- IMU preintegration and visual-inertial calibration (Kalibr-style workflows)
- Camera and lidar extrinsic and intrinsic calibration
- Image signal processing pipelines and synthetic data realism
- Domain randomization and sim-to-real transfer
- Kalman filter consistency testing (NEES, NIS)
- Time synchronization (PTP, hardware triggering, clock offset estimation)
- Radar, sonar, and event-camera simulation
- Weather and environment effects on sensors (rain, fog, glare)
- Hardware-in-the-loop and software-in-the-loop sensor injection
- GPU-accelerated batched sensor simulation for reinforcement learning
- Sensor fault injection and failure-mode testing