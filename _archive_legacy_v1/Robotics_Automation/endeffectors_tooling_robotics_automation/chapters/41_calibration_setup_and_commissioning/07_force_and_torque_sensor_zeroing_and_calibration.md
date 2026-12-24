## Force and Torque Sensor Zeroing and Calibration


### Overview

A six-axis force/torque (F/T) sensor, normally mounted between the robot flange and the end-effector, measures the wrench (three forces and three torques) transmitted through it. Contact-rich tasks such as assembly, polishing, deburring, screwing and hand-guiding depend on this measurement. The raw signal, however, never equals the contact wrench directly. It also contains:

- an electrical and mechanical **offset** (bias),
- the **weight and inertia of the tool** mounted below the sensor,
- **thermal drift**, **creep**, and **cable-induced loads**,
- **cross-axis coupling** that the calibration matrix must unmix,
- a **frame mismatch** between the sensor origin and the point where force matters (the tool center point, TCP).

This topic covers four related procedures that turn raw readings into a trustworthy contact wrench:

| Term | Meaning | Typical owner | Typical frequency |
| --- | --- | --- | --- |
| **Zeroing / taring / biasing** | Subtracting a reference reading so the output is zero under a defined condition | Integrator / runtime software | Every task start, tool change, or after warm-up |
| **Payload (load) identification and gravity compensation** | Estimating tool mass, center of mass, and residual bias so tool weight is removed at any orientation | Integrator / commissioning | At commissioning and after any tool change |
| **Calibration** | Determining the matrix that maps raw gauge signals to a physical wrench | Manufacturer or accredited lab (field re-calibration is rare) | At manufacture and periodically (interval varies by vendor and application) |
| **Verification** | Checking that the whole chain meets accuracy requirements | Integrator / quality | Commissioning, after collisions, and on a periodic schedule |

**Key Points**

- Calibration answers "what is the relationship between gauge signals and wrench?", while zeroing answers "what reading means no external load right now?".
- Zeroing removes a constant offset only. It does not remove tool weight at other orientations, which requires gravity compensation.
- Gravity compensation needs the sensor's orientation relative to the gravity vector, which comes from robot kinematics (or an IMU).
- All results depend on the **sign convention** (force on the sensor by the tool vs. force on the tool by the sensor) and on the **frame definition**. Verify both on each installation.
- Behavior, bias handling, filtering, and available commands differ between vendors and firmware versions. Always confirm against the manufacturer's documentation.

---

### Measurement Model

A strain-gauge F/T sensor has a flexure (a machined elastic element) with several gauges arranged in bridges. Each wrench component deforms the flexure slightly and changes the gauge bridge outputs. Let $\mathbf{v}\in\mathbb{R}^{n}$ be the vector of conditioned bridge signals ($n\ge 6$; many sensors use 6 channels, some use 8 or more for redundancy or temperature compensation). The sensor wrench is

$$\mathbf{w}_s = \begin{bmatrix}\mathbf{f}_s\\ \boldsymbol{\tau}_s\end{bmatrix} = \mathbf{C}\,(\mathbf{v}-\mathbf{v}_0)$$

where:

- $\mathbf{C}\in\mathbb{R}^{6\times n}$ is the **calibration matrix** (units of N/V and N·m/V, or N and N·m per count).
- $\mathbf{v}_0$ is the **bias vector** (the unloaded or reference reading).

Because the flexure is not perfectly decoupled, $\mathbf{C}$ has non-zero off-diagonal terms. These are the mathematical form of **crosstalk** (cross-axis sensitivity).

With a payload and a temperature term the model extends to

$$\mathbf{w}_{ext} = \mathbf{C}\big(\mathbf{v}-\mathbf{v}_0-\mathbf{k}_T\,(T-T_0)\big) - \mathbf{w}_{payload}(\mathbf{R},\mathbf{a},\boldsymbol{\omega})$$

with $\mathbf{k}_T$ the thermal drift coefficients per channel, $T_0$ the reference temperature, and $\mathbf{w}_{payload}$ the gravitational and inertial wrench of the mounted tool.

(svg_diagram) The processing chain is shown below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 260" width="100%" font-family="sans-serif" font-size="12">
<title>F/T Signal Processing Chain (svg_diagram)</title>
<text x="490" y="22" text-anchor="middle" font-size="15" font-weight="bold">F/T Signal Processing Chain (svg_diagram)</text>
<rect x="10" y="60" width="110" height="70" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="65" y="90" text-anchor="middle">Strain gauges</text>
<text x="65" y="108" text-anchor="middle">(bridges)</text>
<rect x="150" y="60" width="110" height="70" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="205" y="90" text-anchor="middle">Amplifier</text>
<text x="205" y="108" text-anchor="middle">+ ADC</text>
<rect x="290" y="60" width="110" height="70" rx="6" fill="#fff4e5" stroke="#333" />
<text x="345" y="90" text-anchor="middle">Bias removal</text>
<text x="345" y="108" text-anchor="middle">v - v0 (zeroing)</text>
<rect x="430" y="60" width="110" height="70" rx="6" fill="#fff4e5" stroke="#333" />
<text x="485" y="90" text-anchor="middle">Calibration</text>
<text x="485" y="108" text-anchor="middle">matrix C</text>
<rect x="570" y="60" width="120" height="70" rx="6" fill="#e6f4ea" stroke="#333" />
<text x="630" y="86" text-anchor="middle">Payload / gravity</text>
<text x="630" y="104" text-anchor="middle">compensation</text>
<text x="630" y="120" text-anchor="middle">(m, c, R, a)</text>
<rect x="720" y="60" width="110" height="70" rx="6" fill="#e6f4ea" stroke="#333" />
<text x="775" y="90" text-anchor="middle">Frame transform</text>
<text x="775" y="108" text-anchor="middle">sensor to TCP</text>
<rect x="860" y="60" width="110" height="70" rx="6" fill="#fce8e6" stroke="#333" />
<text x="915" y="90" text-anchor="middle">Filter +</text>
<text x="915" y="108" text-anchor="middle">controller</text>
<line x1="120" y1="95" x2="148" y2="95" stroke="#333" marker-end="url(#arr)" />
<line x1="260" y1="95" x2="288" y2="95" stroke="#333" marker-end="url(#arr)" />
<line x1="400" y1="95" x2="428" y2="95" stroke="#333" marker-end="url(#arr)" />
<line x1="540" y1="95" x2="568" y2="95" stroke="#333" marker-end="url(#arr)" />
<line x1="690" y1="95" x2="718" y2="95" stroke="#333" marker-end="url(#arr)" />
<line x1="830" y1="95" x2="858" y2="95" stroke="#333" marker-end="url(#arr)" />
<text x="345" y="165" text-anchor="middle" fill="#555">temperature term kT(T-T0)</text>
<line x1="345" y1="150" x2="345" y2="132" stroke="#333" marker-end="url(#arr)" />
<text x="630" y="190" text-anchor="middle" fill="#555">robot pose R, acceleration a</text>
<line x1="630" y1="175" x2="630" y2="132" stroke="#333" marker-end="url(#arr)" />
<text x="490" y="240" text-anchor="middle" fill="#555">Manufacturer-side: gauges, ADC, C. Integrator-side: zeroing, payload compensation, frames, filtering.</text>
</svg>

---

### Zeroing (Taring and Biasing)

#### Why Zero Is Needed

Even with no external load, the reading is non-zero because of:

- **Electrical offset** of the bridges and amplifiers, which also drifts with warm-up.
- **Mounting preload**, from bolt torque, flange non-flatness, and thermal mismatch between the robot flange and the tool.
- **Tool weight** at the current orientation.
- **Cable tension**, from a stiff or poorly strain-relieved cable that pulls on the sensor.
- **Creep and hysteresis** left from previous loads.

#### Hardware vs Software Zeroing

| Method | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **Vendor/firmware bias** | A command (often a network or API command) stores the current reading as the bias inside the sensor or interface | Consistent for all consumers of the data | Behavior and persistence across power cycles are vendor-specific |
| **Controller-level zero** | The robot controller subtracts the current reading (for example, a "zero sensor" script function on many robot controllers) | Integrated with robot programs | Applies only inside that controller's data path |
| **Application-level (software) zero** | Your code averages $N$ samples and subtracts the result | Fully transparent and logged; easy to test | You must apply it everywhere the signal is consumed |

Whichever method is used, make sure the bias is applied **once**. A common commissioning fault is subtracting the bias in both firmware and application code, which produces an offset of the opposite sign.

#### Zeroing Procedure

1. **Warm up.** Power the sensor and interface and wait for the vendor-specified warm-up time. Zeroing in the first minutes of operation bakes the warm-up drift into the offset.
2. **Move to a defined pose.** The robot must be stationary (zero velocity, no controller jitter). For tools with significant weight, use a pose whose orientation is documented, for example "tool pointing down, wrist at the home pose".
3. **Ensure no contact.** Verify that the tool is free of the workpiece, fixtures, and dress packs or hoses that may pull on it.
4. **Wait for settling.** Allow vibrations from the last move to decay (for example, 0.2–1 s depending on the arm and payload).
5. **Average.** Record $N$ samples and compute the mean. The standard error of the mean for white noise with standard deviation $\sigma$ is

$$\sigma_{\bar{x}}=\frac{\sigma}{\sqrt{N}}$$

Choosing $N$ such that $\sigma_{\bar{x}}$ is well below the smallest force you need to resolve is a practical rule. Colored noise (for example, low-frequency drift) averages down more slowly than this formula suggests.

6. **Reject outliers.** Discard the batch if the sample standard deviation exceeds a threshold, which indicates motion or contact.

7. **Store and apply.** Save $\mathbf{v}_0$ (or the wrench bias) together with a timestamp, temperature, and pose.

**Example: stationary-detection zeroing**

```python
import numpy as np
from collections import deque

class FTZeroer:
    """Bias estimator for a 6-axis F/T stream. Units: N and N*m."""

    def __init__(self, n_samples=500, std_limit=(0.05, 0.05, 0.08, 0.002, 0.002, 0.003)):
        self.n_samples = n_samples
        self.std_limit = np.asarray(std_limit)   # per-axis max std allowed during zeroing
        self.buf = deque(maxlen=n_samples)
        self.bias = np.zeros(6)

    def feed(self, wrench):
        """Call at the sensor rate while the robot is held still."""
        self.buf.append(np.asarray(wrench, dtype=float))

    def try_zero(self):
        """Returns True if a bias was accepted."""
        if len(self.buf) < self.n_samples:
            return False
        data = np.vstack(self.buf)               # shape (N, 6)
        std = data.std(axis=0, ddof=1)
        if np.any(std > self.std_limit):         # motion, contact, or noise too high
            return False
        self.bias = data.mean(axis=0)
        return True

    def apply(self, wrench):
        return np.asarray(wrench, dtype=float) - self.bias
```

**Output (illustrative)**

```text
try_zero() -> True
bias = [ 0.31, -0.22, 12.87, -0.011, -0.024, 0.002 ]   # N, N, N, N*m, N*m, N*m
apply(raw) at the same pose -> [ ~0, ~0, ~0, ~0, ~0, ~0 ]
```

#### What Zeroing Does Not Fix

If the tool is rotated after zeroing, the gravity component in the sensor frame changes and the "zeroed" reading is no longer zero. Zeroing in one orientation removes tool weight **only at that orientation**. For tasks with changing orientation, use payload identification and gravity compensation (next section).

#### When to Re-Zero

- At the start of each task or cycle, before the first contact.
- After a tool change, a tool re-grip, or any cable re-routing.
- After a collision or overload event (also check for permanent set, see Verification).
- When ambient temperature has changed noticeably since the last zero.
- Periodically during long contact-free periods ("zero on approach"). Make sure the approach pose is repeatable and the robot is stationary.

---

### Payload Identification and Gravity Compensation

#### Model

Let ${}^{w}\mathbf{R}_s$ be the rotation of the sensor frame in the world frame (from robot forward kinematics plus the fixed flange-to-sensor transform), and $\mathbf{g}_w=[0,0,-g]^T$ the gravity vector in the world frame. Gravity expressed in the sensor frame is

$$\mathbf{g}_s = {}^{w}\mathbf{R}_s^{T}\,\mathbf{g}_w$$

Convention used here: the sensor reports the wrench applied **to the sensor by the tool side**, so with no external contact the static reading is the tool's weight. (Some vendors use the opposite sign. Check with a known weight.) With tool mass $m$, center of mass $\mathbf{c}$ in the sensor frame, and unknown constant bias $\mathbf{f}_b,\boldsymbol{\tau}_b$:

$$\mathbf{f}_m = \mathbf{f}_b + m\,\mathbf{g}_s$$



$$\boldsymbol{\tau}_m = \boldsymbol{\tau}_b + \mathbf{c}\times(m\,\mathbf{g}_s) = \boldsymbol{\tau}_b - [\mathbf{g}_s]_\times (m\,\mathbf{c})$$

where $[\mathbf{a}]_\times$ is the skew-symmetric (cross-product) matrix of $\mathbf{a}$. These equations are **linear** in the parameter vector

$$\boldsymbol{\theta}=[\,m,\ \mathbf{f}_b^T,\ (m\mathbf{c})^T,\ \boldsymbol{\tau}_b^T\,]^T\in\mathbb{R}^{10}$$

so stacking readings from $K$ stationary poses gives an ordinary least-squares problem $\mathbf{A}\boldsymbol{\theta}=\mathbf{b}$, with per-pose blocks

$$\mathbf{A}_k=\begin{bmatrix}\mathbf{g}_{s,k} & \mathbf{I}_3 & \mathbf{0} & \mathbf{0}\\ \mathbf{0} & \mathbf{0} & -[\mathbf{g}_{s,k}]_\times & \mathbf{I}_3\end{bmatrix},\qquad
\mathbf{b}_k=\begin{bmatrix}\mathbf{f}_{m,k}\\ \boldsymbol{\tau}_{m,k}\end{bmatrix}$$

The compensated external wrench is then

$$\mathbf{f}_{ext}=\mathbf{f}_m-\mathbf{f}_b-m\,\mathbf{g}_s,\qquad
\boldsymbol{\tau}_{ext}=\boldsymbol{\tau}_m-\boldsymbol{\tau}_b-\mathbf{c}\times(m\,\mathbf{g}_s)$$

#### Pose Selection

- Poses must change the direction of gravity in the sensor frame. With a single pose, $m$ and $\mathbf{f}_b$ cannot be separated.
- Use at least 3 well-spread poses as a hard minimum, and 6–12 in practice, with rotations about at least two non-parallel axes (for example, tool pointing down, up, and horizontal in several directions).
- Stay within the robot's reach and the cable's bend limits, and make sure no hoses or cables are dragged between poses.
- Inspect the condition number of $\mathbf{A}$ before trusting the result. A large value indicates the poses did not excite all parameters.
- Hold each pose until the robot has settled, then average $N$ samples as for zeroing.

**Example: least-squares payload identification**

```python
import numpy as np

def skew(v):
    return np.array([[0, -v[2],  v[1]],
                     [v[2],  0, -v[0]],
                     [-v[1], v[0],  0]])

def identify_payload(R_ws_list, wrench_list, g=9.80665):
    """
    R_ws_list : list of 3x3 rotations of the sensor frame in the world frame (one per pose)
    wrench_list: list of averaged raw wrenches [fx,fy,fz,tx,ty,tz] measured at those poses
    Convention: sensor reports force/torque applied to it by the tool (static reading = weight).
    Returns dict with mass, center of mass (sensor frame), force bias, torque bias, cond(A), rms residual.
    """
    g_w = np.array([0.0, 0.0, -g])
    A_rows, b_rows = [], []
    for R_ws, w in zip(R_ws_list, wrench_list):
        g_s = R_ws.T @ g_w
        Af = np.hstack([g_s.reshape(3, 1), np.eye(3), np.zeros((3, 3)), np.zeros((3, 3))])
        At = np.hstack([np.zeros((3, 1)), np.zeros((3, 3)), -skew(g_s), np.eye(3)])
        A_rows += [Af, At]
        b_rows += [w[:3], w[3:]]
    A = np.vstack(A_rows)            # (6K, 10)
    b = np.concatenate(b_rows)       # (6K,)
    theta, *_ = np.linalg.lstsq(A, b, rcond=None)
    m = theta[0]
    return {
        "mass": m,
        "f_bias": theta[1:4],
        "com": theta[4:7] / m,       # assumes m > 0 (tool actually mounted)
        "tau_bias": theta[7:10],
        "cond_A": np.linalg.cond(A),
        "rms_residual": np.sqrt(np.mean((A @ theta - b) ** 2)),
    }

def compensate(raw_wrench, R_ws, params, g=9.80665):
    g_s = R_ws.T @ np.array([0.0, 0.0, -g])
    f_g = params["mass"] * g_s
    f = raw_wrench[:3] - params["f_bias"] - f_g
    t = raw_wrench[3:] - params["tau_bias"] - np.cross(params["com"], f_g)
    return np.concatenate([f, t])
```

**Example: numeric sanity check**

Assume $m=1.2$ kg, so the weight is $mg\approx 11.77$ N, and $\mathbf{c}=[0.002,\,-0.001,\,0.08]^T$ m in the sensor frame.

- **Tool pointing straight down** (sensor $z$ down the tool axis, so $\mathbf{g}_s=[0,0,9.81]^T$): the gravity force is $[0,0,11.77]$ N and the gravity torque is $\mathbf{c}\times\mathbf{f}_g=[-0.0118,\,-0.0235,\,0]$ N·m. The torque is small because the center of mass lies almost on the axis.
- **Tool horizontal** (sensor $x$ pointing up, so $\mathbf{g}_s=[-9.81,0,0]^T$): the gravity force is $[-11.77,0,0]$ N and the gravity torque is $[0,\,-0.942,\,-0.0118]$ N·m. The same tool now produces almost 1 N·m from the 8 cm lever arm.

This shows why a single zero taken in the downward pose leaves a large torque error when the tool is tilted.

#### Dynamic (Inertial) Compensation

During motion, the tool's inertia also loads the sensor. With $\mathbf{a}_s$ the linear acceleration of the sensor origin expressed in the sensor frame, the force equation extends (same sign convention) to

$$\mathbf{f}_m=\mathbf{f}_b+\mathbf{f}_{ext}+m(\mathbf{g}_s-\mathbf{a}_s)$$

so $\mathbf{f}_{ext}=\mathbf{f}_m-\mathbf{f}_b-m(\mathbf{g}_s-\mathbf{a}_s)$. The torque equation gains additional terms for angular acceleration and gyroscopic effects ($\mathbf{I}\dot{\boldsymbol{\omega}}+\boldsymbol{\omega}\times\mathbf{I}\boldsymbol{\omega}$, with $\mathbf{I}$ the tool inertia tensor) and for the lever arm of the linear acceleration. Acceleration estimates from numerically differentiated joint encoders are noisy. An IMU mounted on the tool plate is often preferred for fast motions. Whether the extra complexity is justified depends on tool mass and acceleration levels. [Inference]: for light tools and slow contact tasks, quasi-static gravity compensation is often sufficient.

---

### Calibration

#### Purpose and Scope

Calibration determines $\mathbf{C}$ (and, where used, temperature coefficients). For commercial sensors this is normally done by the manufacturer using a controlled loading fixture with reference standards, and the matrix is stored in the sensor or supplied in a calibration file or certificate. Integrators typically do **not** recompute $\mathbf{C}$, but they do need to understand it for the following reasons:

- to choose the correct **calibration range** (full-scale loads and overload limits),
- to detect when a sensor has **drifted or been damaged** and needs return for recalibration,
- to import the right matrix when the vendor supplies raw gauge data,
- to build or evaluate **in-house or research sensors**.

Accredited calibration is performed by labs that work to documented standards (for example, laboratories accredited to ISO/IEC 17025). Reference standards for uniaxial force instruments are covered in separate standards such as ISO 376; multi-axis calibration practice is vendor- or lab-specific.

#### Static Calibration by Least Squares

Apply $N$ known wrenches $\mathbf{w}_i$ (using dead weights, a reference load cell, or a multi-axis calibration fixture) and record the bias-corrected signals $\mathbf{u}_i=\mathbf{v}_i-\mathbf{v}_0$. Stack them into $\mathbf{W}\in\mathbb{R}^{N\times 6}$ and $\mathbf{U}\in\mathbb{R}^{N\times n}$. The model $\mathbf{w}_i=\mathbf{C}\mathbf{u}_i$ becomes $\mathbf{W}=\mathbf{U}\mathbf{C}^T$, with least-squares solution

$$\mathbf{C}^T=\mathbf{U}^{+}\mathbf{W}=(\mathbf{U}^T\mathbf{U})^{-1}\mathbf{U}^T\mathbf{W}$$

where $\mathbf{U}^+$ is the Moore–Penrose pseudoinverse. Requirements for a well-posed fit:

- $N\ge n$ is the minimum, and $N\gg n$ is preferred.
- The applied wrenches must span all six DOF, including **combined** loadings. Single-axis loads alone do not excite crosstalk terms independently of one another in a robust way.
- Loads must cover the working range, in both positive and negative directions, to reveal nonlinearity and asymmetry.
- The lever arms used to generate torques must be known accurately, since a lever-arm error becomes a calibration error directly.
- The orientation of the fixture relative to gravity and the sensor axes must be known.

**Example: building reference wrenches from hanging weights and fitting C**

```python
import numpy as np

def wrench_from_weight(mass_kg, r_m, g=9.80665, direction=np.array([0, 0, -1.0])):
    """Pure weight force applied at point r (in sensor frame) -> wrench about the sensor origin."""
    f = mass_kg * g * direction
    tau = np.cross(r_m, f)
    return np.concatenate([f, tau])

def fit_calibration_matrix(U, W):
    """
    U : (N, n) bias-corrected gauge signals
    W : (N, 6) applied reference wrenches
    Returns C (6 x n), rms residual per axis, condition number of U.
    """
    Ct, *_ = np.linalg.lstsq(U, W, rcond=None)     # (n, 6)
    C = Ct.T
    resid = W - U @ Ct
    return C, np.sqrt(np.mean(resid ** 2, axis=0)), np.linalg.cond(U)

def error_percent_full_scale(U, W, C, full_scale):
    """Max absolute error per axis as a percentage of full-scale (FS) loading."""
    err = np.abs(W - U @ C.T)
    return 100.0 * err.max(axis=0) / np.asarray(full_scale)
```

The sensor signal-to-wrench relationship is approximately linear but not exactly, so check the residual structure. A U-shaped residual versus load usually indicates nonlinearity or hysteresis that a single linear matrix cannot capture.

#### Performance Metrics

| Metric | Definition | Typical way to measure |
| --- | --- | --- |
| **Nonlinearity** (% FS) | Maximum deviation of the output from the best-fit straight line | Load and unload through several points, fit a line |
| **Hysteresis** (% FS) | Maximum difference between loading and unloading readings at the same load | Compare ascending and descending sweeps |
| **Repeatability** (% FS) | Spread of readings when the same load is applied repeatedly | Repeat the same load many times |
| **Crosstalk** (% of applied load) | Off-axis output when load is applied on a single axis | Read the off-diagonal terms of $\mathbf{C}\mathbf{S}$ where $\mathbf{S}$ is the sensitivity matrix, or measure directly |
| **Resolution** | Smallest detectable change, set by noise and ADC quantization | Noise histogram at zero load, plus ADC step size |
| **Noise floor** | Standard deviation of the unloaded signal (often quoted in RMS at a bandwidth) | Record at rest and compute $\sigma$ |
| **Thermal drift** (% FS/°C) | Change of zero or sensitivity per unit temperature change | Soak at different temperatures, record zero shift |
| **Creep** (% FS over time) | Output change under constant load | Hold a load and log versus time |
| **Overload rating** | Maximum load without permanent change in calibration | Manufacturer specification (do not test destructively) |

Percent-of-full-scale figures are quoted relative to each axis's rated capacity, not relative to the current load, so small loads can have large relative errors.

#### Condition Number and Decoupling Quality

A well-designed flexure gives a calibration matrix whose dominant entries lie on the diagonal. The condition number $\kappa(\mathbf{C})=\sigma_{max}/\sigma_{min}$ (ratio of largest to smallest singular value) indicates how much measurement noise is amplified in the weakest direction. A large $\kappa$ means one wrench direction is measured poorly (typically the torque about the axis with the lowest stiffness and sensitivity trade-off). Check $\kappa$ when comparing sensors or when a re-calibration produces a matrix that looks very different from the previous one.

#### Temperature Compensation

Gauge sensitivity and offset change with temperature. Common mitigations:

- bridge-level compensation in the sensor hardware (for example, temperature-matched gauges and compensation resistors),
- an additional temperature channel with a software correction of the form $\mathbf{v}_{corr}=\mathbf{v}-\mathbf{v}_0-\mathbf{k}_T(T-T_0)$,
- thermal isolation of the sensor from the process (hot tools, spindles, welding heat) with thermal breaks or insulators,
- re-zeroing after the thermal state stabilizes.

If the process heats the tool (grinding, welding, laser, heated gripper fingers), expect zero drift during the cycle. Identify the drift rate by logging the zeroed signal during a representative contact-free thermal run, then decide between compensation, thermal isolation, and more frequent re-zeroing.

---

### Frames and Wrench Transformation

The sensor reports the wrench in its own frame $\{s\}$ at the sensor origin, but the application usually needs the wrench at the **TCP** in the tool frame $\{t\}$ (or in the base or world frame). Let ${}^{t}\mathbf{R}_s$ be the rotation of the sensor frame in the tool frame, and $\mathbf{p}$ the position of the **sensor origin relative to the TCP, expressed in the tool frame**. Then

# $$ \begin{bmatrix}\mathbf{f}_t\ \boldsymbol{\tau}_t\end{bmatrix}

\begin{bmatrix}

{}^{t}\mathbf{R}*s & \mathbf{0}\

[\mathbf{p}]*\times,{}^{t}\mathbf{R}_s & {}^{t}\mathbf{R}_s

\end{bmatrix}

\begin{bmatrix}\mathbf{f}_s\ \boldsymbol{\tau}_s\end{bmatrix}

$$

This follows from rotating both vectors into $\{t\}$ and moving the torque reference point from the sensor origin to the TCP: $\boldsymbol{\tau}_t={}^{t}\mathbf{R}_s\boldsymbol{\tau}_s+\mathbf{p}\times\mathbf{f}_t$.

**Example: wrench transform helper**

```python
import numpy as np

def skew(v):
    return np.array([[0, -v[2],  v[1]],
                     [v[2],  0, -v[0]],
                     [-v[1], v[0],  0]])

def transform_wrench(w_s, R_ts, p_t):
    """
    w_s  : [fx,fy,fz,tx,ty,tz] in the sensor frame, about the sensor origin
    R_ts : rotation of the sensor frame expressed in the tool frame
    p_t  : position of the sensor origin relative to the TCP, in the tool frame
    """
    f_t = R_ts @ w_s[:3]
    tau_t = R_ts @ w_s[3:] + np.cross(p_t, f_t)
    return np.concatenate([f_t, tau_t])
```

A frequent source of error is a wrong TCP offset: a force of 20 N with a 10 cm lever-arm error produces a 2 N·m torque error at the TCP. Verify the TCP definition before trusting torque-based control.

---

### Commissioning Workflow

```mermaid
flowchart TD
    A[Mechanical install: flatness, bolt torque, alignment pins] --> B[Cable routing and strain relief]
    B --> C[Electrical check: power, grounding, shielding, interface link]
    C --> D[Warm-up per vendor guidance]
    D --> E[Load vendor calibration file and set units]
    E --> F[Verify axis directions and sign convention with a push test]
    F --> G[Define sensor frame, tool frame and TCP offset]
    G --> H[Zero in a documented pose]
    H --> I[Payload identification: multi-pose least squares]
    I --> J[Gravity compensation check at new orientations]
    J --> K{Residual within acceptance limits?}
    K -- No --> L[Fix cable, mounting or poses and repeat from payload identification]
    L --> I
    K -- Yes --> M[Known-weight and drift verification]
    M --> N{Pass?}
    N -- No --> O[Investigate: overload, loose bolts, thermal, vendor recalibration]
    O --> D
    N -- Yes --> P[Record parameters, version and sign-off]
```

#### Step-by-Step Notes

1. **Mechanical installation.**
   - Mount on clean, flat, burr-free surfaces. Follow the manufacturer's bolt pattern, bolt grade, and tightening torque and sequence. Uneven preload creates large, drifting offsets.
   - Use the dowel or locating pins if provided, so the sensor axes are aligned repeatably with the flange and tool.
   - Keep the sensor out of the load path of any stray mechanical connection (for example, a hose clamped to both the tool and the robot arm).
2. **Cabling.** Leave a service loop, fix the cable at the robot arm with strain relief, and avoid routing across joints with large rotation ranges. Cable stiffness is a real, orientation-dependent load that cannot be removed by a single zero.
3. **Electrical and communications.** Check supply voltage, shielding and grounding (to avoid ground loops and noise from drives and welders), and the interface (analog, fieldbus, or Ethernet-based). Confirm the sample rate and any built-in filter settings. Document the filter cutoff, because it affects both noise and control bandwidth.
4. **Sign and axis check.**
   - Push the tool gently along each sensor axis by hand and confirm the sign and axis of the largest response.
   - Apply a known torque (for example, a small mass hung on a known lever) and confirm the sign of the torque axis.
   - Compare against the sensor's drawn axes and the robot's tool frame. A frame error of 90° or a mirrored axis is a common integration fault and will destabilize force control.
5. **Zero and payload identification.** Follow the procedures above, saving the results in a versioned configuration file. A tool change requires a new identification (or stored parameters per tool).
6. **Compensation check.** Move to several orientations not used for identification, keep the tool free, and verify that the compensated output remains near zero (see acceptance criteria below).
7. **Verification and documentation.** Record the results, sensor serial number, calibration certificate reference, firmware version, tool mass and COM, bias values, and the date.

---

### Verification Tests

| Test | How | What it reveals |
| --- | --- | --- |
| **Known-weight test** | Hang a certified mass from the tool at a known point, then compare the compensated reading with $mg$ and $\mathbf{r}\times m\mathbf{g}$ | Scale, sign, frame, and TCP errors |
| **Gravity residual test** | Move the free tool through unseen orientations and record the compensated output | Quality of mass, COM, and bias identification, and cable effects |
| **Drift test** | Hold the robot still, tool free, for 10–30 minutes and log the zeroed signal | Thermal drift, creep, electrical drift |
| **Repeatability test** | Return to the same pose repeatedly and compare the readings | Hysteresis, backlash in the mounting, cable memory |
| **Linearity spot check** | Apply two or three different known loads on each axis | Gross nonlinearity or wrong full-scale setting |
| **Contact test** | Press against a reference scale or reference load cell in a defined direction | End-to-end accuracy in the real configuration |
| **Post-collision check** | Re-run the unloaded zero shift and known-weight tests after any crash or overload event | Permanent set or damaged flexure |

**Acceptance criteria** should be derived from the process. For example, require that the gravity residual be a small fraction of the smallest force or torque the application must resolve (for example, 10% of the desired contact force set-point) and that drift over the cycle time stay below a defined fraction of that same value. [Inference]: such fractions are engineering rules of thumb rather than normative values, so confirm them against your application's risk assessment.

---

### Common Failure Modes

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Output drifts steadily after power-up | Insufficient warm-up or a thermal gradient | Allow warm-up, insulate from process heat, zero after stabilization |
| Zeroed reading wanders as the wrist rotates | No gravity compensation, wrong mass/COM, or cable load | Identify the payload with multiple poses, fix cable routing |
| Torque error grows with force | Wrong TCP offset or COM | Verify the TCP definition and the COM estimate |
| One axis reads the opposite sign | Convention mismatch or a mirrored frame | Re-check the vendor axis drawing and the sign convention of the controller |
| Bias jumps after a tool change | The old bias or payload still applied | Re-zero and update the payload parameters for the new tool |
| Noisy force control, buzzing, or instability | Excess sensor noise, filter delay, or frame error | Review filter settings, verify the frame, and check grounding and shielding |
| Permanent zero offset after an impact | Flexure yielded or the mounting shifted | Inspect, retorque bolts, re-zero, and send for recalibration if the offset persists |
| Double-subtracted bias | Bias applied in both firmware and application | Apply the bias in exactly one place |
| Readings differ between two consumers of the same sensor | Different filters, units, or bias states | Standardize on a single processed stream |

---

### Filtering and Signal Conditioning Considerations

- **Low-pass filtering** reduces noise but adds phase lag, which reduces the stability margin of force and admittance control. Choose the cutoff relative to the control bandwidth and the dominant mechanical resonances.
- **Notch filters** can remove known structural or tool resonances (for example, a spindle frequency) at the cost of local phase distortion.
- **Sampling** at a rate well above the control rate and above the filter cutoff avoids aliasing (confirm vendor-specific internal filters and decimation).
- **Quantization** matters for small ranges. If the sensor capacity is large relative to the contact forces of interest, resolution can limit the task regardless of calibration. Choose the sensor range to match the task.
- Apply zeroing and compensation on the **same filtered** stream used by the controller, so that biases computed on one signal are not subtracted from a differently filtered one.

---

### Safety and Operational Considerations

- Respect the **overload ratings** during commissioning, especially when hand-guiding, jogging, or testing tools. Overloads can permanently change the calibration without any visible damage.
- Do not treat the F/T sensor's reading as a certified safety measurement unless it is part of a safety-rated function designed, validated, and certified for that purpose. Collaborative applications that must meet contact force limits (for example, those referenced in ISO/TS 15066) are normally validated using dedicated force measurement devices. Sensor zero and calibration quality should be considered inputs to that validation, not substitutes.
- Define and document **who is allowed to re-zero** and under what conditions, so a bias taken during contact or motion cannot silently corrupt production data.
- Include a plausibility monitor in production: a reading far outside the expected range at a known free pose indicates a stale bias, a tool change, or damage.

---

**Conclusion**

Reliable force measurement depends on a layered chain: a calibrated sensor (the matrix $\mathbf{C}$), a correct bias (zeroing), a validated payload model (mass, center of mass, bias) that removes tool weight at any orientation, correct frames and TCP, and ongoing verification. Zeroing is fast but handles only a fixed offset. Gravity compensation extends this across orientations, and calibration, normally handled by the manufacturer or an accredited lab, defines the physical meaning of the numbers. Treat parameters, versions, and test results as controlled commissioning records, and re-verify after tool changes, collisions, thermal changes, and at defined intervals. Behavior and tooling vary by vendor and firmware, so validate each step on the actual hardware.

**Related Topics**

- Strain-gauge flexure design, bridge circuits, and signal conditioning
- Tool center point (TCP) calibration and tool frame identification
- Payload and inertia identification for robot controllers
- Force control and impedance/admittance control tuning
- Hand-guiding and lead-through programming with F/T sensing
- Fingertip, joint-torque, and motor-current-based force estimation
- Measurement uncertainty budgets and traceability
- Collaborative robot contact force validation and measurement devices
- Sensor fusion of F/T, IMU, and vision during contact tasks
- Periodic recalibration scheduling and condition monitoring of F/T sensors