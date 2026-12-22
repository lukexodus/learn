## Inertial Measurement Units


### Overview

An **inertial measurement unit (IMU)** is a sensor package that measures the motion of a rigid body using inertial effects. A typical robotic IMU contains:

- A **3-axis gyroscope** measuring angular velocity.
- A **3-axis accelerometer** measuring *specific force* (the non-gravitational acceleration, plus a reaction to gravity when stationary).
- Optionally a **3-axis magnetometer** (a 9-DoF "MARG" sensor: Magnetic, Angular Rate, Gravity) and sometimes a **barometer** or temperature sensor.

An IMU on its own provides measurements. When these are combined with a filtering algorithm and an initial condition, the resulting system estimates orientation, velocity, and position. A full **inertial navigation system (INS)** or **attitude and heading reference system (AHRS)** adds this processing. An IMU is a *proprioceptive* sensor: it measures the robot's own motion, not the environment.

**Key Points**

- Gyroscopes give smooth, high-rate angular velocity but their integrated angle **drifts** because of bias and noise.
- Accelerometers measure specific force, so when the body is quasi-static they provide an **absolute gravity reference** for roll and pitch. They cannot observe yaw.
- Magnetometers provide an absolute heading reference but are easily corrupted by hard-iron and soft-iron distortion and by nearby currents and ferrous structures.
- Double integration of accelerometer data diverges quickly (position error grows quadratically with a constant bias, and the effect of orientation error grows even faster), so inertial-only dead reckoning is useful only over short horizons without aiding sensors.
- Most MEMS IMUs in robots are **consumer or industrial grade**. Their error characteristics are modeled by bias, scale factor, misalignment, noise density, and bias instability.
- Calibration (intrinsic, extrinsic, and temperature) and time synchronization determine whether a good sensor performs well inside a fusion system.

### Physical Principles

#### MEMS Gyroscopes

Most robotic gyroscopes are **MEMS Coriolis vibratory gyroscopes**. A proof mass is driven to oscillate at velocity $\mathbf{v}$ along a drive axis. When the sensor rotates with angular velocity $\boldsymbol{\omega}$, the Coriolis force acts on the proof mass:

$$\mathbf{F}_c = -2m\,\boldsymbol{\omega}\times\mathbf{v}$$

This force produces a displacement along an orthogonal sense axis. It is detected capacitively and converted into a signal proportional to $\boldsymbol{\omega}$.

Other technologies exist at higher cost and performance: fiber-optic gyroscopes (FOG) and ring-laser gyroscopes (RLG), both based on the **Sagnac effect**, where the phase shift between counter-propagating beams is proportional to rotation rate:

$$\Delta\phi = \frac{8\pi A}{\lambda c}\,\Omega$$

Here $A$ is the enclosed loop area, $\lambda$ the wavelength, $c$ the speed of light, and $\Omega$ the rotation rate normal to the loop. FOGs and RLGs are used in tactical- and navigation-grade systems and are much larger and more expensive than MEMS parts.

#### MEMS Accelerometers

A MEMS accelerometer is typically a spring-suspended proof mass $m$ with stiffness $k$. Under acceleration $a$ along its sense axis, the mass deflects by

$$x = \frac{m\,a}{k}$$

Capacitive plates detect the displacement. The sensor therefore reports specific force: when at rest on a table, it reads $+1\,g$ upward (the reaction to gravity), and in free fall it reads approximately zero.

#### Magnetometers

Magnetometers in IMUs commonly use Hall, anisotropic magnetoresistive (AMR), or other magnetoresistive effects. They measure the local magnetic field vector in the body frame, from which heading relative to magnetic north can be derived when the sensor is level or after tilt compensation.

### Frames and Notation

An IMU sits in a **body frame** $\{b\}$ (sensor axes). Navigation uses a **world frame** $\{w\}$ (for example, East-North-Up or North-East-Down). The rotation matrix $R_{wb}$ maps vectors from body to world coordinates. Axis conventions, such as ENU versus NED and the sign of each sensor axis, vary by device and software stack, so confirm them in the datasheet and the middleware conventions before fusing.

### Measurement Models

The commonly used simplified models are:

$$\tilde{\boldsymbol{\omega}}_b = \boldsymbol{\omega}_b + \mathbf{b}_g + \mathbf{n}_g$$



$$\tilde{\mathbf{a}}_b = R_{bw}\left(\mathbf{a}_w - \mathbf{g}_w\right) + \mathbf{b}_a + \mathbf{n}_a$$

where:

- $\boldsymbol{\omega}_b$ is the true angular rate in the body frame, and $\mathbf{a}_w$ is the true linear acceleration in the world frame.
- $\mathbf{g}_w$ is the gravity vector in the world frame (for ENU, $\mathbf{g}_w = [0,\,0,\,-9.81]^T\ \text{m/s}^2$).
- $R_{bw}=R_{wb}^T$.
- $\mathbf{b}_g$, $\mathbf{b}_a$ are slowly varying biases, modeled as random walks: $\dot{\mathbf{b}}_g=\mathbf{n}_{bg}$, $\dot{\mathbf{b}}_a=\mathbf{n}_{ba}$.
- $\mathbf{n}_g$, $\mathbf{n}_a$ are white measurement noise terms.

A fuller calibration model adds scale factor and axis misalignment:

$$\tilde{\mathbf{s}} = M\,\mathbf{s} + \mathbf{b} + \mathbf{n}, \qquad M = \begin{bmatrix} s_x & m_{xy} & m_{xz}\\ m_{yx} & s_y & m_{yz}\\ m_{zx} & m_{zy} & s_z \end{bmatrix}$$

The diagonal terms are scale-factor errors and the off-diagonal terms are cross-axis sensitivity (non-orthogonality and misalignment). Gyroscopes also show a small **g-sensitivity** (response to linear acceleration), and accelerometers can exhibit temperature-dependent scale and bias.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="Helvetica, Arial, sans-serif">
<title>IMU Measurement Chain (svg_diagram)</title>
<rect x="0" y="0" width="780" height="360" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">IMU Measurement Chain (svg_diagram)</text>
<rect x="30" y="70" width="170" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="115" y="98" text-anchor="middle" font-size="13" font-weight="bold" fill="#1b5e20">True motion</text>
<text x="115" y="118" text-anchor="middle" font-size="11" fill="#333">ω (rad/s), a − g (m/s²)</text>
<rect x="260" y="70" width="190" height="70" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="355" y="98" text-anchor="middle" font-size="13" font-weight="bold" fill="#e65100">MEMS sensing element</text>
<text x="355" y="118" text-anchor="middle" font-size="11" fill="#333">Scale, misalignment, bias, noise</text>
<rect x="510" y="70" width="240" height="70" rx="8" fill="#e8eaf6" stroke="#3949ab" stroke-width="2" />
<text x="630" y="98" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a237e">ADC + digital filter</text>
<text x="630" y="118" text-anchor="middle" font-size="11" fill="#333">Low-pass, decimation, timestamp</text>
<line x1="200" y1="105" x2="260" y2="105" stroke="#333" stroke-width="2" />
<polygon points="260,105 250,99 250,111" fill="#333" />
<line x1="450" y1="105" x2="510" y2="105" stroke="#333" stroke-width="2" />
<polygon points="510,105 500,99 500,111" fill="#333" />
<rect x="260" y="220" width="190" height="70" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="355" y="248" text-anchor="middle" font-size="13" font-weight="bold" fill="#880e4f">Calibration + filtering</text>
<text x="355" y="268" text-anchor="middle" font-size="11" fill="#333">Bias removal, fusion (EKF / AHRS)</text>
<rect x="510" y="220" width="240" height="70" rx="8" fill="#e0f2f1" stroke="#00695c" stroke-width="2" />
<text x="630" y="248" text-anchor="middle" font-size="13" font-weight="bold" fill="#004d40">State estimate</text>
<text x="630" y="268" text-anchor="middle" font-size="11" fill="#333">Orientation, velocity, position</text>
<path d="M630 140 L630 180 L355 180 L355 220" fill="none" stroke="#333" stroke-width="2" />
<polygon points="355,220 349,210 361,210" fill="#333" />
<line x1="450" y1="255" x2="510" y2="255" stroke="#333" stroke-width="2" />
<polygon points="510,255 500,249 500,261" fill="#333" />

<text x="390" y="330" text-anchor="middle" font-size="12" fill="#333">Raw readings are corrupted by sensor errors; calibration and fusion recover usable state estimates</text>

</svg>

### Error Characterization

#### Noise and Bias Terms

| Error Term | Description | Effect |
| --- | --- | --- |
| Turn-on bias | Constant offset present at each power-up | Initial drift; can be calibrated at rest |
| In-run bias instability | Slow bias fluctuation during operation | Limits long-term drift; the best-case floor of a sensor |
| Angle/velocity random walk (ARW/VRW) | White noise integrated into the angle or velocity | Error growing as $\sqrt{t}$ |
| Rate/acceleration random walk | Bias driven by white noise | Error growing faster than $\sqrt{t}$ |
| Scale-factor error | Gain error of the sensitivity | Error proportional to input magnitude |
| Axis misalignment | Non-orthogonal or misaligned axes | Cross-coupling between axes |
| Temperature sensitivity | Bias and scale vary with temperature | Drift during warm-up and environmental change |
| Vibration rectification, g-sensitivity | Vibration produces apparent bias | Significant on legged and aerial platforms |
| Quantization | ADC resolution limit | Floor on resolvable change |

#### Allan Variance

The standard tool for identifying IMU noise terms is the **Allan variance**. Given a long static recording, split into clusters of duration $\tau$ with cluster averages $\bar{\Omega}_k$, the Allan variance is

$$\sigma^2(\tau) = \frac{1}{2}\left\langle\left(\bar{\Omega}_{k+1}-\bar{\Omega}_k\right)^2\right\rangle$$

On a log-log plot of $\sigma(\tau)$ against $\tau$, characteristic slopes identify the dominant noise process:

| Slope | Noise process | Reading |
| --- | --- | --- |
| $-1/2$ | Angle (or velocity) random walk | Value at $\tau=1\,\text{s}$ gives $N$ |
| $0$ (flat minimum) | Bias instability | Minimum value gives $B$ (often scaled by about 0.664) |
| $+1/2$ | Rate (acceleration) random walk | Value at $\tau=3\,\text{s}$ gives $K$ |
| $+1$ | Rate ramp | Drift trend |

The noise density $N$ (white noise on the rate) and the random-walk density $K$ for the bias feed directly into the process and measurement noise matrices of a Kalman filter. Data-sheet noise densities are commonly specified in $\text{°/s}/\sqrt{\text{Hz}}$ for gyroscopes and $\mu g/\sqrt{\text{Hz}}$ for accelerometers. The discrete-time standard deviation of white noise sampled at rate $f_s$ is

$$\sigma_d = \frac{\sigma_c}{\sqrt{\Delta t}}, \qquad \Delta t=\frac{1}{f_s}$$

where $\sigma_c$ is the continuous-time noise density. The bias random-walk standard deviation per step is $\sigma_{bd}=\sigma_{bc}\sqrt{\Delta t}$.

```mermaid
flowchart LR
    A["Static IMU log (hours)"] --> B["Split into clusters of length tau"]
    B --> C["Compute cluster averages"]
    C --> D["Allan variance sigma squared of tau"]
    D --> E["Log-log plot"]
    E --> F["Fit slope -1/2: random walk N"]
    E --> G["Fit flat region: bias instability B"]
    E --> H["Fit slope +1/2: rate random walk K"]
    F --> I["Kalman filter noise parameters"]
    G --> I
    H --> I
```

#### Error Growth from Integration

For a constant gyro bias $b_g$ and constant accelerometer bias $b_a$ (ignoring orientation coupling):

$$\delta\theta(t)\approx b_g\,t, \qquad \delta v(t)\approx b_a\,t, \qquad \delta p(t)\approx \tfrac{1}{2}\,b_a\,t^2$$

Orientation error couples into position through gravity. A tilt error $\delta\theta$ leaves a residual gravity component $g\,\delta\theta$ in the horizontal acceleration, so

$$\delta p(t)\approx \tfrac{1}{6}\,g\,b_g\,t^3$$

for a constant gyro bias. Consider an accelerometer bias of $0.01\ \text{m/s}^2$ acting for 60 s: $\delta p\approx \tfrac12(0.01)(60)^2 = 18\ \text{m}$. This is why unaided MEMS inertial navigation is practical only for short intervals.

### Attitude Representation and Propagation

#### Representations

| Representation | Parameters | Pros | Cons |
| --- | --- | --- | --- |
| Euler angles (roll, pitch, yaw) | 3 | Intuitive | Gimbal lock (pitch near $\pm 90^\circ$), convention-dependent |
| Rotation matrix | 9 (3 DoF) | No singularity, easy vector rotation | Redundant, needs re-orthonormalization |
| Unit quaternion | 4 (3 DoF) | No singularity, compact, efficient | Double cover ($q$ and $-q$), needs normalization |
| Rotation vector (axis-angle) | 3 | Minimal, good for error-state | Singular near $2\pi$ rotation |

#### Quaternion Kinematics

With $\mathbf{q}=[q_w,\,q_x,\,q_y,\,q_z]^T$ representing body-to-world rotation and body angular velocity $\boldsymbol{\omega}_b$:

$$\dot{\mathbf{q}}=\tfrac{1}{2}\,\mathbf{q}\otimes\begin{bmatrix}0\\ \boldsymbol{\omega}_b\end{bmatrix}$$

A first-order discrete update over $\Delta t$ uses the incremental rotation $\delta\mathbf{q}$:

$$\delta\mathbf{q}=\begin{bmatrix}\cos\!\left(\tfrac{\|\boldsymbol{\omega}\|\Delta t}{2}\right)\\[4pt]\dfrac{\boldsymbol{\omega}}{\|\boldsymbol{\omega}\|}\sin\!\left(\tfrac{\|\boldsymbol{\omega}\|\Delta t}{2}\right)\end{bmatrix},\qquad \mathbf{q}_{k+1}=\mathbf{q}_k\otimes\delta\mathbf{q}$$

followed by normalization $\mathbf{q}\leftarrow\mathbf{q}/\|\mathbf{q}\|$. For small $\|\boldsymbol{\omega}\|\Delta t$, use the series expansion to avoid division by zero.

#### Roll and Pitch from the Accelerometer

When linear acceleration is small compared with gravity (quasi-static), with reading $\tilde{\mathbf{a}}=[a_x, a_y, a_z]^T$ in a right-handed body frame with $z$ up when level:

$$\phi=\operatorname{atan2}(a_y,\,a_z),\qquad \theta=\operatorname{atan2}\!\left(-a_x,\ \sqrt{a_y^2+a_z^2}\right)$$

These formulas depend on the axis convention and are invalid under strong acceleration (turning, braking, vibration).

#### Tilt-Compensated Heading

With roll $\phi$, pitch $\theta$ and magnetometer reading $\mathbf{m}=[m_x,m_y,m_z]^T$ (after hard/soft-iron correction), the field is rotated into the horizontal plane:

$$m_{x}'=m_x\cos\theta+m_z\sin\theta$$



$$m_{y}'=m_x\sin\phi\sin\theta+m_y\cos\phi-m_z\sin\phi\cos\theta$$



$$\psi_{mag}=\operatorname{atan2}(-m_y',\,m_x')$$

This gives heading relative to magnetic north. Converting to true north requires adding the local **magnetic declination**. Sign conventions again depend on frame definitions.

### Sensor Fusion for Orientation

```mermaid
flowchart TD
    G["Gyroscope: angular rate"] --> P["Propagate attitude (prediction)"]
    P --> F["Fusion filter"]
    A["Accelerometer: gravity direction"] --> F
    M["Magnetometer: magnetic north"] --> F
    X["Optional: vision, LiDAR, GNSS, odometry"] --> F
    F --> Q["Orientation estimate (quaternion)"]
    F --> B["Bias estimates (gyro and accel)"]
    B --> P
```

#### Complementary Filter

The complementary filter combines a high-pass-filtered gyro integral with a low-pass-filtered accelerometer angle. For a single axis:

$$\hat{\theta}_k=\alpha\left(\hat{\theta}_{k-1}+\omega_k\,\Delta t\right)+(1-\alpha)\,\theta_{acc,k}$$

The time constant of the crossover is approximately

$$\tau_c=\frac{\alpha\,\Delta t}{1-\alpha}$$

For $\Delta t=0.005\ \text{s}$ and $\alpha=0.98$, $\tau_c\approx0.245\ \text{s}$. Below roughly $1/(2\pi\tau_c)$ the accelerometer dominates and above it the gyro dominates.

#### Mahony and Madgwick Filters

These are widely used lightweight AHRS filters:

- **Mahony filter**: a nonlinear complementary filter on $SO(3)$ with a proportional-integral correction. The orientation error is the cross product between the measured and estimated gravity (and magnetic) directions, and the integral term estimates gyro bias.

$$\boldsymbol{\omega}_{corr}=\tilde{\boldsymbol{\omega}}+K_p\,\mathbf{e}+K_i\int\mathbf{e}\,dt,\qquad \mathbf{e}=\hat{\mathbf{v}}\times\mathbf{v}_{meas}$$

- **Madgwick filter**: a gradient-descent correction on the quaternion with a single tunable gain $\beta$ that sets the weight of accelerometer/magnetometer correction against gyro integration.

Both are inexpensive enough for microcontrollers. Gains require tuning for the platform's dynamics [Inference: heavier accelerations or vibration generally call for lower correction gains, at the cost of slower drift correction].

#### Error-State (Multiplicative) Extended Kalman Filter

The standard approach for high-quality estimation is an **error-state Kalman filter (ESKF)**. A nominal state is propagated with raw IMU data, and a small error state is estimated by a Kalman filter. As a refresher, the Kalman filter recursively updates a state estimate and covariance by predicting with a motion model and correcting with measurement residuals.

A typical state:

- Nominal: position $\mathbf{p}$, velocity $\mathbf{v}$, quaternion $\mathbf{q}$, gyro bias $\mathbf{b}_g$, accelerometer bias $\mathbf{b}_a$ (optionally gravity).
- Error: $\delta\mathbf{x}=[\delta\mathbf{p},\,\delta\mathbf{v},\,\delta\boldsymbol{\theta},\,\delta\mathbf{b}_g,\,\delta\mathbf{b}_a]^T$, 15 dimensions.

Nominal propagation (continuous form):

$$\dot{\mathbf{p}}=\mathbf{v},\qquad \dot{\mathbf{v}}=R(\mathbf{q})\left(\tilde{\mathbf{a}}-\mathbf{b}_a\right)+\mathbf{g}_w,\qquad \dot{\mathbf{q}}=\tfrac{1}{2}\mathbf{q}\otimes\begin{bmatrix}0\\ \tilde{\boldsymbol{\omega}}-\mathbf{b}_g\end{bmatrix}$$

Error-state dynamics (linearized):

$$\delta\dot{\mathbf{p}}=\delta\mathbf{v}$$



$$\delta\dot{\mathbf{v}}=-R\,[\tilde{\mathbf{a}}-\mathbf{b}_a]_\times\,\delta\boldsymbol{\theta}-R\,\delta\mathbf{b}_a-R\,\mathbf{n}_a$$



$$\delta\dot{\boldsymbol{\theta}}=-[\tilde{\boldsymbol{\omega}}-\mathbf{b}_g]_\times\,\delta\boldsymbol{\theta}-\delta\mathbf{b}_g-\mathbf{n}_g$$



$$\delta\dot{\mathbf{b}}_g=\mathbf{n}_{bg},\qquad \delta\dot{\mathbf{b}}_a=\mathbf{n}_{ba}$$

where $[\cdot]_\times$ is the skew-symmetric cross-product matrix. After each measurement update from an aiding sensor, the error estimate is injected into the nominal state and reset to zero. The ESKF avoids quaternion over-parameterization problems and keeps the error small so linearization stays accurate.

Observability note: roll, pitch, and gyro bias components are observable from gravity. Yaw is observable only with a magnetometer or another heading source (vision, LiDAR, GNSS velocity, wheel odometry with motion). Without heading aiding, yaw drifts [Inference: the exact observability depends on motion excitation and sensor configuration].

#### Preintegration

In optimization-based estimators (visual-inertial and LiDAR-inertial odometry and SLAM), high-rate IMU samples between two keyframes $i$ and $j$ are combined into a single **preintegrated measurement** $\Delta\mathbf{R}_{ij}$, $\Delta\mathbf{v}_{ij}$, $\Delta\mathbf{p}_{ij}$ that is independent of the initial state and can be corrected to first order when bias estimates change. This keeps factor-graph optimization efficient.

### Calibration

#### Gyroscope Calibration

1. **Static bias**: hold the IMU stationary for several seconds, average the output, and store it as the bias. Repeat after warm-up, because bias shifts with temperature.
2. **Scale factor and misalignment**: use a rate table, or approximate with known rotations (rotating the IMU through known angles and comparing integrated angle with reference).
3. **Temperature calibration**: record bias across a temperature sweep and fit a polynomial correction.

#### Accelerometer Calibration

A standard **multi-position static calibration** places the IMU in several stationary orientations (at least six, with each axis up and down). In each pose, the norm of the corrected reading should equal $\|\mathbf{g}\|$. Solve for $M$ and $\mathbf{b}$ by least squares:

$$\min_{M,\mathbf{b}}\sum_k\left(\left\|M^{-1}\left(\tilde{\mathbf{a}}_k-\mathbf{b}\right)\right\|-\|\mathbf{g}\|\right)^2$$

#### Magnetometer Calibration

The ideal magnetometer readings over all orientations lie on a **sphere**. Hard-iron effects (permanent magnets, fixed fields on the robot) shift the sphere center, and soft-iron effects (ferrous materials distorting the field) deform it into an **ellipsoid**:

$$\mathbf{m}_{cal}=A_{si}\left(\mathbf{m}_{raw}-\mathbf{b}_{hi}\right)$$

Calibration rotates the sensor through many orientations, fits an ellipsoid to the data, and computes $\mathbf{b}_{hi}$ and $A_{si}$. Calibration must be performed **in place on the assembled robot**, with motors and electronics in their normal operating state, since a robot's own currents change the local field.

#### Extrinsic and Temporal Calibration

- **Extrinsics**: the rigid transform $T_{bs}$ between IMU and other sensors (camera, LiDAR, wheel odometry frame). Tools estimate this from motion data, and errors appear as systematic drift in fused estimates.
- **Time offset**: the delay between IMU and camera or LiDAR timestamps. Even a few milliseconds matters during fast motion. Estimate with online or offline calibration and prefer hardware triggering and hardware timestamps.
- **Lever arm**: if the IMU is not at the point of interest (center of mass or wheel axle), rotation couples into apparent linear acceleration:

$$\mathbf{a}_{point}=\mathbf{a}_{imu}+\dot{\boldsymbol{\omega}}\times\mathbf{r}+\boldsymbol{\omega}\times(\boldsymbol{\omega}\times\mathbf{r})$$

### IMU Grades and Selection

| Grade | Typical Gyro Bias Instability | Typical Technology | Typical Use |
| --- | --- | --- | --- |
| Consumer | Tens to hundreds of °/h | MEMS | Phones, hobby robots, toys |
| Industrial | Roughly a few to tens of °/h | MEMS | Mobile robots, drones, AGVs, robot arms |
| Tactical | Roughly 0.1 to a few °/h | High-end MEMS, FOG | Defense, high-end autonomy, survey |
| Navigation | Below about 0.01 °/h | RLG, FOG | Aircraft, submarines, ships |

[Unverified: grade boundaries and numbers are indicative and vary by source and manufacturer. Always use the datasheet and, ideally, your own Allan variance analysis.]

**Selection criteria:**

| Criterion | Consideration |
| --- | --- |
| Noise density and bias instability | Sets drift and the best achievable accuracy |
| Measurement range | Gyro full scale (for example $\pm 250$ to $\pm 2000\,°/s$) and accelerometer range (for example $\pm 2$ to $\pm 16\,g$); too large a range lowers resolution, too small clips under shock |
| Output data rate and bandwidth | Must exceed control or estimation rates; check internal filter delay |
| Vibration robustness | Important for legged robots, drones, and engines; mechanical isolation or filtering may be needed |
| Temperature performance | Factory compensation and on-chip temperature sensor |
| Interface | SPI (preferred for high rate and low jitter), I²C, UART, CAN, USB, Ethernet, or fieldbus |
| Time synchronization | Hardware sync pin or timestamp support for sensor fusion |
| On-board processing | Built-in AHRS filters, FIFO buffers, and interrupts |
| Functional safety | Safety-rated IMUs for certified applications |

### Integration Practices

#### Mounting and Vibration

- Mount rigidly to the robot structure, close to the center of rotation or the point whose state matters, and with known axis alignment.
- Avoid mounting on thin panels or flexible plates that resonate and amplify vibration.
- Use soft mounts or gel dampers where the vibration spectrum is harsh. This can shift resonances and reduce rectification error, but adds compliance that must stay outside the estimation bandwidth.
- Keep magnetometers away from motors, power cables, and magnets. Distance and shielding both help.

#### Sampling and Filtering

The sampling rate must satisfy Nyquist for the motion and vibration content, and the internal digital low-pass filter should be set so that aliasing is controlled. Typical output rates are 100 Hz to a few kHz. Inertial navigation integration steps are generally run at the full IMU rate. Heavy filtering introduces **group delay**, which must be accounted for in fusion because it acts like a time offset.

#### Typical Robotics Usage

| Application | IMU Role |
| --- | --- |
| Self-balancing robot | Fast pitch and pitch-rate feedback in the balance control loop |
| Quadrotor / UAV | Attitude estimate for the flight controller, high-rate inner loop |
| Legged robot | Base orientation and angular rate for state estimation, fused with leg kinematics and contact detection |
| Mobile manipulator or AGV | Heading and slip detection, fused with wheel odometry |
| Visual-inertial / LiDAR-inertial odometry | Motion prior between camera or LiDAR frames, scale observability for monocular vision, motion distortion correction for LiDAR scans |
| Robot arm | End-effector vibration sensing, tool orientation, and payload or collision detection with link-mounted IMUs |
| Underwater and field robots | Dead-reckoning support with Doppler velocity log or other aiding |

### Example: Complementary Filter Orientation Estimator

The following Python example estimates roll and pitch from gyro and accelerometer data, using a complementary filter and an accelerometer-validity gate.

```python
import math

G = 9.81

class ComplementaryAHRS:
    def __init__(self, alpha=0.98, gate=0.15):
        self.alpha = alpha
        self.gate = gate               # allowed | |a| - g | / g for accel trust
        self.roll = 0.0
        self.pitch = 0.0
        self.gyro_bias = [0.0, 0.0, 0.0]

    def calibrate_gyro(self, samples):
        """Average gyro readings while the robot is stationary."""
        n = len(samples)
        self.gyro_bias = [sum(s[i] for s in samples) / n for i in range(3)]

    def update(self, gyro, accel, dt):
        gx, gy, _ = [gyro[i] - self.gyro_bias[i] for i in range(3)]
        ax, ay, az = accel

        # Gyro propagation (small-angle, roll-pitch only)
        roll_g = self.roll + gx * dt
        pitch_g = self.pitch + gy * dt

        # Accelerometer tilt (valid only if body is not accelerating strongly)
        a_norm = math.sqrt(ax * ax + ay * ay + az * az)
        if abs(a_norm - G) / G < self.gate:
            roll_a = math.atan2(ay, az)
            pitch_a = math.atan2(-ax, math.sqrt(ay * ay + az * az))
            self.roll = self.alpha * roll_g + (1 - self.alpha) * roll_a
            self.pitch = self.alpha * pitch_g + (1 - self.alpha) * pitch_a
        else:
            # Reject accelerometer correction during high dynamics
            self.roll, self.pitch = roll_g, pitch_g

        return self.roll, self.pitch


ahrs = ComplementaryAHRS()
ahrs.calibrate_gyro([(0.010, -0.005, 0.002)] * 200)   # stationary samples (rad/s)

dt = 0.01
# Robot tilted ~10 degrees in roll, gyro reads only bias
roll_true = math.radians(10.0)
accel = (0.0, G * math.sin(roll_true), G * math.cos(roll_true))
gyro = (0.010, -0.005, 0.002)

for _ in range(500):                  # 5 s
    roll, pitch = ahrs.update(gyro, accel, dt)

print(f"roll  = {math.degrees(roll):.2f} deg")
print(f"pitch = {math.degrees(pitch):.2f} deg")
```

**Output**

```plaintext
roll  = 10.00 deg
pitch = 0.00 deg
```

The estimate converges to the true tilt because the accelerometer correction removes the gyro-integration offset, while bias subtraction keeps the gyro path unbiased. The gate (`|a| ≈ g`) skips the accelerometer correction under strong dynamic acceleration, in which case the estimate relies on gyro integration alone and begins to drift. Yaw is not estimated here because gravity does not observe it.

### Example: Static Allan Deviation Estimation

```python
import numpy as np

def allan_deviation(x, fs, taus):
    """Non-overlapping Allan deviation for a rate signal x sampled at fs (Hz)."""
    out = []
    for tau in taus:
        m = int(tau * fs)                    # samples per cluster
        n = len(x) // m                      # number of clusters
        if n < 3:
            out.append(np.nan)
            continue
        means = x[: n * m].reshape(n, m).mean(axis=1)
        avar = 0.5 * np.mean(np.diff(means) ** 2)
        out.append(np.sqrt(avar))
    return np.array(out)

# Synthetic gyro: white noise (ARW) + bias random walk
rng = np.random.default_rng(0)
fs = 100.0
N = int(3600 * fs)                           # 1 hour
white = rng.normal(0, 0.005, N)              # rad/s white noise
walk = np.cumsum(rng.normal(0, 1e-6, N))     # bias random walk
x = white + walk

taus = np.logspace(-1, 3, 25)
adev = allan_deviation(x, fs, taus)

# Angle random walk: read sigma(tau) at tau = 1 s from the -1/2 slope region
idx = np.argmin(np.abs(taus - 1.0))
print(f"sigma(1 s) = {adev[idx]:.5f} rad/s")
print(f"min sigma  = {np.nanmin(adev):.6f} rad/s (bias instability region)")
```

**Output**

```plaintext
sigma(1 s) ≈ 0.0005 rad/s   (approximate; depends on random seed)
min sigma  ≈ 0.0001 rad/s   (approximate; depends on random seed)
```

For white noise of standard deviation $\sigma_w$ per sample at rate $f_s$, the Allan deviation at $\tau=1\,\text{s}$ is approximately $\sigma_w/\sqrt{f_s\cdot 1\,\text{s}}$, giving $0.005/\sqrt{100}=0.0005$ rad/s, consistent with the first line. The exact printed values vary with the random seed and number of clusters, and the minimum depends on where the white-noise slope meets the random-walk slope. In practice, use recordings of several hours and an overlapping estimator.

### Failure Modes and Diagnostics

| Failure Mode | Symptom | Detection / Mitigation |
| --- | --- | --- |
| Gyro saturation | Clipped rates during fast rotation or impact | Choose adequate range; flag samples at full scale |
| Accelerometer saturation | Clipped specific force during shock | Wider range; shock isolation |
| Vibration-induced bias | Apparent tilt or velocity drift on aerial and legged platforms | Mechanical damping, higher bandwidth sampling with proper filtering |
| Magnetic disturbance | Heading jumps near motors, steel, or cables | Compare field magnitude with expected value; reject outliers; fall back to other heading sources |
| Thermal transients | Bias drift after power-on | Warm-up period; temperature compensation |
| Time-stamp jitter or dropped samples | Integration errors and fusion inconsistencies | Hardware timestamps; sequence counters; FIFO reads |
| Wrong axis convention or sign | Orientation mirrored or rotated incorrectly | Rotation tests: roll, pitch, yaw by hand against expected outputs |
| Loss of aiding (GNSS, vision) | Rapid error growth | Covariance monitoring, graceful degradation, fault flags |
| Gravity magnitude error | Residual acceleration bias | Use local gravity value for high-precision work |

**Quick sanity tests**

- Stationary: accelerometer norm $\approx 9.81\ \text{m/s}^2$, gyro outputs near zero (small bias).
- Rotate about each axis by 90° and verify the integrated gyro angle and the accelerometer gravity direction agree.
- Free fall or very low-g situations should give accelerometer readings near zero.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating accelerometer output as pure acceleration | Gravity corrupts motion estimates | Subtract the rotated gravity vector using the attitude estimate |
| Double-integrating raw accelerometer data for position | Position diverges within seconds | Use aiding sensors; limit use to short horizons |
| Using Euler angles for integration | Gimbal lock and singularities | Use quaternions or rotation matrices |
| Skipping quaternion normalization | Numerical drift and invalid rotations | Normalize every update |
| Assuming a magnetometer is reliable indoors or on a robot | Large heading errors | Calibrate in place; monitor field magnitude; use other heading references |
| Ignoring time offset and filter delay | Inconsistent fusion, especially at high dynamics | Calibrate time offset; use hardware sync |
| Wrong noise parameters in the filter | Over- or under-confident estimates | Derive from Allan variance; tune with real data |
| Ignoring lever arm | Apparent acceleration during rotation | Compensate with known IMU-to-reference offset |
| Not re-estimating gyro bias online | Drift as temperature changes | Include bias in the filter state |
| Mounting on a vibrating or flexible surface | Noisy data and rectification error | Rigid mounting or deliberate damping, and appropriate filtering |

**Conclusion**

An IMU supplies the high-rate, always-available motion information on which control and state estimation depend. Gyroscopes and accelerometers have complementary strengths and weaknesses: the gyro is smooth but drifts, and the accelerometer gives a gravity reference but is corrupted by dynamics. Their errors are characterized through bias, noise, scale, and misalignment, and are quantified with Allan variance. Good results require correct attitude representation, a fusion algorithm suited to the application (complementary, Mahony/Madgwick, or error-state Kalman), calibration of intrinsics, extrinsics, and time offsets, and awareness of observability limits, particularly for yaw and for position. Over any extended period an IMU must be aided by exteroceptive or kinematic references to keep estimates bounded.

**Related Topics**

- Allan variance analysis and noise modeling for Kalman filter tuning
- Error-state Kalman filters and quaternion algebra
- IMU preintegration and visual-inertial odometry
- LiDAR-inertial odometry and motion distortion correction
- Magnetometer calibration and magnetic disturbance rejection
- Legged-robot state estimation with leg odometry and contact detection
- Wheel odometry and IMU fusion for mobile robots
- Time synchronization, hardware triggering, and timestamping
- Extrinsic calibration of IMU with camera and LiDAR
- GNSS/INS integration (loosely and tightly coupled)
- Vibration isolation and mechanical mounting of inertial sensors
- Functional safety and redundancy for inertial sensing