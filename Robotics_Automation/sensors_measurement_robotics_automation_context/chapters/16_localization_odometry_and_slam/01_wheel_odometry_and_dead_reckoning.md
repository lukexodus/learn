## Wheel Odometry and Dead Reckoning


### Overview

Wheel odometry estimates a robot's change in position and orientation over time by measuring wheel rotation (typically via encoders) and integrating that motion using the robot's known kinematic model. It is the most common instantiation of **dead reckoning** in mobile robotics — the general technique of estimating current position by advancing a previously known position using measured or estimated velocity/heading over elapsed time, without direct external reference. Wheel odometry is prized for being self-contained, low-cost, and available at high update rates, but it is fundamentally subject to unbounded error accumulation over distance/time, motivating its near-universal pairing with other sensors (GPS, IMU, visual/LiDAR-based localization) in practical systems.

### Dead Reckoning: The General Principle

**Key Points**

- Dead reckoning estimates a new position by integrating estimated velocity (or displacement) and heading forward from a known previous position:

$$x_k = x_{k-1} + v_k \cos(\theta_k) \, \Delta t, \qquad y_k = y_{k-1} + v_k \sin(\theta_k) \, \Delta t$$

- Because each new position estimate is derived from the *previous* estimate plus a noisy incremental measurement, errors accumulate additively (and, in the case of heading error, multiplicatively into position error) over successive steps — this **unbounded error growth** is the defining structural weakness of all pure dead-reckoning approaches, wheel odometry included.
- The technique predates modern robotics by centuries (originating in maritime navigation, estimating position from heading, speed, and elapsed time absent GPS/satellite reference) — wheel odometry is simply its robotic instantiation using wheel rotation as the velocity/displacement proxy.

### Wheel Encoders: The Sensing Layer

**Key Points**

- **Incremental (quadrature) encoders** are the most common sensor for wheel odometry, producing a pulse train as the wheel rotates; two phase-offset channels (A and B) allow both rotation count and rotation direction to be determined from the relative phase/ordering of pulse edges.
- **Absolute encoders** report a unique code for each angular position within a revolution (rather than incremental pulses), providing position information immediately upon power-up without requiring a reference/homing move — a distinction that matters for systems needing valid position data immediately at startup, though absolute encoders are typically higher cost than incremental encoders for comparable resolution.
- **Resolution** (pulses per revolution, PPR) directly determines the finest angular increment the encoder can distinguish; combined with wheel radius, this determines the finest linear distance increment resolvable per encoder count — higher-resolution encoders reduce **quantization error** but do not address the more fundamental slippage- and calibration-related error sources discussed below.

### Kinematic Models for Odometry Integration

#### Differential Drive

For a differential-drive robot (two independently driven wheels, common in mobile robotics), given left and right wheel angular velocities $\omega_L$, $\omega_R$ (or measured incremental distances $\Delta s_L$, $\Delta s_R$) and wheelbase $L$ (distance between wheels):

$$\Delta s = \frac{\Delta s_L + \Delta s_R}{2}, \qquad \Delta\theta = \frac{\Delta s_R - \Delta s_L}{L}$$



$$x_k = x_{k-1} + \Delta s \cos\left(\theta_{k-1} + \frac{\Delta\theta}{2}\right), \qquad y_k = y_{k-1} + \Delta s \sin\left(\theta_{k-1} + \frac{\Delta\theta}{2}\right), \qquad \theta_k = \theta_{k-1} + \Delta\theta$$

**Key Points**

- Using the *midpoint* heading ($\theta_{k-1} + \Delta\theta/2$) rather than the pose's heading before or after the increment is a standard refinement that improves integration accuracy for a given update rate, since it better approximates the (generally curved) actual path traveled during the interval compared to a naive first-order update using only the starting heading.

#### Ackermann (Car-Like) Steering

For Ackermann-steered vehicles (a single effective steering angle $\delta$ at the front, common in car-like robots), the kinematic bicycle model gives:

$$\dot{x} = v\cos\theta, \qquad \dot{y} = v\sin\theta, \qquad \dot{\theta} = \frac{v}{L}\tan\delta$$

where $L$ is the wheelbase and $v$ is the vehicle's forward speed, typically derived from driven-wheel encoder measurements.

**Key Points**

- Because Ackermann steering geometry constrains the vehicle's turning radius as a function of steering angle, odometry integration for these platforms depends on accurate knowledge of both wheelbase and the actual (possibly nonlinearly related to commanded) steering angle — a source of additional model error distinct from pure wheel-slip effects.

#### Omnidirectional (Mecanum/Omni-Wheel) Drive

For omnidirectional platforms, individual wheel velocities are combined via a drive-specific kinematic transform (dependent on wheel roller angles and mounting geometry) to recover the full planar velocity vector $(\dot{x}, \dot{y}, \dot{\theta})$, which is then integrated identically to the differential-drive case. [Inference: exact transform matrix is platform/wheel-configuration-specific and not reducible to a single universal formula without specifying the wheel arrangement.]

```mermaid
flowchart TD
    A[Left Wheel Encoder] --> C[Compute Delta s_L]
    B[Right Wheel Encoder] --> D[Compute Delta s_R]
    C --> E[Kinematic Model - differential drive equations]
    D --> E
    E --> F[Delta x, Delta y, Delta theta]
    F --> G[Integrate into Previous Pose]
    G --> H[Updated Pose Estimate: x, y, theta]
    H -.becomes previous pose next step.-> G
```

### Practical Example: Differential Drive Odometry Update (Python)

```python
import math

def update_odometry(x, y, theta, delta_s_left, delta_s_right, wheelbase):
    """
    x, y, theta: current pose estimate
    delta_s_left, delta_s_right: incremental distance traveled by each wheel
                                   since the last update (meters)
    wheelbase: distance between the two wheels (meters)
    returns: updated (x, y, theta)
    """
    delta_s = (delta_s_left + delta_s_right) / 2.0
    delta_theta = (delta_s_right - delta_s_left) / wheelbase

    # Use midpoint heading for improved integration accuracy
    theta_mid = theta + delta_theta / 2.0

    x_new = x + delta_s * math.cos(theta_mid)
    y_new = y + delta_s * math.sin(theta_mid)
    theta_new = theta + delta_theta

    return x_new, y_new, theta_new
```

**Key Points**

- `delta_s_left`/`delta_s_right` are typically computed from raw encoder counts via `distance_per_count = (2 * pi * wheel_radius) / counts_per_revolution`, multiplied by the encoder count delta since the previous update — accuracy of this conversion depends directly on accurate knowledge of the true wheel radius, which can itself change slightly with tire wear, pressure (for pneumatic wheels), or load. [Inference: magnitude of this effect is platform-specific.]

### Sources of Odometry Error

**Key Points**

- **Wheel slip**: Loss of traction (e.g., on smooth or loose surfaces, during rapid acceleration/deceleration, or when navigating obstacles) causes actual wheel rotation to not correspond to actual ground displacement — this is generally the single largest and least predictable error source in wheel odometry, since it is not correctable by any fixed calibration and depends on surface conditions, load, and dynamics at the time of occurrence.
- **Systematic errors**: Errors that are consistent and repeatable given the same conditions — e.g., unequal wheel diameters (differential drive), inaccurate wheelbase measurement, or encoder resolution/gearing miscalibration. These are, in principle, correctable through careful calibration procedures (such as the widely cited **UMBmark** method for differential-drive systematic error calibration), since they produce a consistent bias rather than random variation. [Unverified: specific calibration procedure names and methodologies should be verified against their original publications before being cited as current best practice.]
- **Non-systematic errors**: Errors that vary unpredictably between otherwise identical trials — wheel slippage, surface irregularities, and unmodeled dynamic effects fall into this category, and are fundamentally not correctable via fixed calibration; they are instead typically modeled statistically (as process noise in a Kalman filter, for example) rather than eliminated.
- **Heading (orientation) error is particularly consequential**: because position is derived by integrating displacement in the direction of the current heading estimate, a heading error causes the estimated position to drift in the *wrong direction* over subsequent integration steps, compounding rapidly — this is why heading accuracy is often the dominant driver of overall odometry accuracy degradation over distance, motivating the common practice of fusing wheel odometry with a gyroscope specifically to improve heading accuracy even when position is derived primarily from wheel encoders.

### Unbounded Error Growth and the Case for Fusion

**Key Points**

- Because odometry error accumulates without bound as a robot travels farther (commonly characterized qualitatively as growing roughly with distance traveled or number of turns, with the exact functional growth rate being platform- and surface-dependent), pure wheel odometry alone is generally unsuitable as a robot's sole localization source for any mission of significant duration or distance. [Inference: precise growth-rate characterization varies across platforms/environments and specific published error models.]
- This unbounded-drift characteristic is the canonical motivating example for **sensor fusion** combining odometry (a complementary sensor providing high-rate, always-available relative motion, but unboundedly drifting) with an absolute or drift-free reference source — GPS outdoors, or SLAM-based localization against a map indoors — typically via an Extended Kalman Filter or a factor-graph/optimization-based estimator, correcting accumulated drift whenever the absolute reference is available.
- Odometry nonetheless remains valuable even in a fused system specifically *because* of its high update rate and full availability (including in GPS-denied or feature-poor environments where the absolute reference is temporarily unavailable) — it is rarely discarded even when better absolute references exist, precisely because of the redundancy/complementarity rationale underlying most robotic sensor fusion architectures.

### Related Topics

- Rationale for Sensor Fusion: Redundancy and Complementarity
- The Kalman Filter and Extended Kalman Filter for Pose Estimation
- Visual Odometry and Visual-Inertial Odometry
- IMU-Based Dead Reckoning and Strapdown Inertial Navigation
- Systematic Odometry Error Calibration (UMBmark and Related Methods)
- Encoder Types: Incremental vs. Absolute
- SLAM Approaches for Drift-Free Localization in GPS-Denied Environments