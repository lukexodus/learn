## Wheel Encoder Odometry Pipeline

### Overview

A wheel encoder odometry pipeline is the applied processing chain by which raw rotary encoder pulses from a mobile robot's wheels are converted into an estimate of the robot's incremental displacement and, through integration, its overall pose (position and orientation) relative to a starting reference frame. This item provides an implementation-focused treatment of the full pipeline — from raw encoder signal decoding through kinematic modeling to pose integration — building on the encoder characterization and fault-mode concepts introduced earlier in this curriculum.

### Encoder Signal Fundamentals

#### Quadrature Encoding

Most wheel encoders used in mobile robotics are incremental rotary encoders producing two square-wave output channels (commonly labeled A and B) in quadrature — offset by 90 electrical degrees — allowing both direction and magnitude of rotation to be determined from the relative phase and sequence of transitions between the two channels.

```mermaid
flowchart LR
    A[Encoder disk rotation] --> B[Channel A pulses]
    A --> C[Channel B pulses - 90 deg phase offset]
    B --> D[Quadrature decoder logic]
    C --> D
    D --> E{Which channel leads?}
    E -- A leads B --> F[Forward direction, increment count]
    E -- B leads A --> G[Reverse direction, decrement count]
```

#### Resolution and Counts Per Revolution (CPR)

$$\text{Effective resolution (counts/rev)} = \text{PPR} \times 4$$

where PPR (pulses per revolution) is the encoder's native rating, and the factor of 4 arises from 4x decoding — counting both the rising and falling edges of both quadrature channels, which is standard practice in most encoder interface implementations to maximize effective angular resolution from a given physical encoder disk.

**Example**: A 500 PPR (pulses per revolution) incremental encoder, decoded using standard 4x quadrature decoding, yields an effective resolution of 2000 counts per revolution, corresponding to an angular resolution of $360°/2000 = 0.18°$ per count.

### Raw Encoder Count to Wheel Displacement

$$d_{\text{wheel}} = \frac{\Delta \text{counts}}{\text{CPR}} \times \pi \times D_{\text{wheel}}$$

where $\Delta\text{counts}$ is the change in accumulated encoder count over the sample interval, CPR is counts per revolution (from the resolution calculation above), and $D_{\text{wheel}}$ is the wheel diameter — converting raw count changes into a linear distance traveled by that wheel over the sample interval, assuming no wheel slip.

### Differential-Drive Kinematic Model

For a differential-drive mobile robot (two independently driven wheels), the wheel displacement measurements from both encoders are combined using the robot's kinematic model to estimate the robot's linear and angular displacement.

```mermaid
flowchart TD
    A[Left wheel encoder counts] --> B[Left wheel displacement d_L]
    C[Right wheel encoder counts] --> D[Right wheel displacement d_R]
    B --> E[Differential-drive kinematic model]
    D --> E
    E --> F[Linear displacement delta-s]
    E --> G[Angular displacement delta-theta]
    F --> H[Pose integration]
    G --> H
    H --> I[Updated robot pose: x, y, theta]
```

$$\Delta s = \frac{d_R + d_L}{2}, \quad \Delta \theta = \frac{d_R - d_L}{W}$$

where $d_R$ and $d_L$ are the right and left wheel linear displacements over the sample interval, $W$ is the wheel track width (the distance between the two wheels' contact points), $\Delta s$ is the robot's net linear displacement, and $\Delta \theta$ is the robot's change in heading — this relationship was also referenced under Fault Detection and Isolation Methods as the basis for an analytical redundancy check against IMU-measured yaw rate.

### Pose Integration

The incremental displacement and heading change computed at each sample interval are integrated to update the robot's estimated pose in the global (or starting) reference frame, using either a simple Euler integration or a more accurate exact/arc-based integration method.

#### Simple Euler Integration

$$x_k = x_{k-1} + \Delta s \cos(\theta_{k-1}), \quad y_k = y_{k-1} + \Delta s \sin(\theta_{k-1}), \quad \theta_k = \theta_{k-1} + \Delta \theta$$

This approach assumes the robot moves in a straight line during each discrete sample interval before rotating, which introduces a systematic approximation error that grows with sample interval duration and with the magnitude of $\Delta\theta$ per sample.

#### Exact (Arc-Based) Integration

A more accurate approach models the robot's motion during each sample interval as an arc of constant curvature rather than a straight-line segment followed by an instantaneous rotation, reducing the integration error introduced by the simple Euler method, particularly relevant at lower sampling rates or during higher angular velocity motion.

$$x_k = x_{k-1} + \frac{\Delta s}{\Delta \theta}\left[\sin(\theta_{k-1} + \Delta\theta) - \sin(\theta_{k-1})\right], \quad y_k = y_{k-1} - \frac{\Delta s}{\Delta \theta}\left[\cos(\theta_{k-1} + \Delta\theta) - \cos(\theta_{k-1})\right]$$

with the straight-line special case ($\Delta\theta \to 0$) handled separately to avoid division by zero, per standard numerical implementation practice.

[Inference] The practical accuracy difference between simple Euler and exact arc-based integration depends on the specific sampling rate and typical angular velocities of the platform; at sufficiently high sampling rates relative to the robot's dynamics, the difference between the two methods becomes small, while at lower sampling rates or higher angular velocities the arc-based method's accuracy advantage becomes more significant.

### Error Sources and Accumulation

Odometry accuracy is fundamentally limited by several error sources, each contributing to the unbounded position and heading drift characteristic of dead-reckoning-based estimation discussed under Graceful Degradation Strategies for Sensor Failure.

| Error Source | Description | Effect on Estimate |
| --- | --- | --- |
| Wheel slip | Wheel rotation without corresponding ground contact displacement (low-traction surfaces, wheel spin during acceleration) | Introduces displacement error not captured by encoder count alone — a systematic dead-reckoning limitation, not an encoder fault |
| Encoder resolution quantization | Finite encoder resolution introduces a minimum detectable displacement increment | Small per-sample quantization error, generally negligible relative to other sources at typical encoder resolutions |
| Wheel diameter uncertainty | Actual effective rolling diameter differs from nominal specification due to manufacturing tolerance, tire pressure/wear, or load | Systematic scale error in linear displacement, requiring calibration |
| Wheelbase/track width uncertainty | Actual effective track width differs from the nominal mechanical measurement | Systematic scale error in angular displacement estimation |
| Uneven terrain/surface irregularity | Wheel contact point geometry varies with surface irregularities | Non-systematic displacement error, harder to calibrate out |
| Encoder fault modes | Bias, drift, noise, dropout as characterized under Sensor Fault Modes | Adds to base dead-reckoning error; dropout is particularly consequential given displacement integration's dependence on continuous count tracking |

$$\sigma_{\text{position}}^2(t) \propto t^n$$

As introduced under Graceful Degradation Strategies for Sensor Failure, odometry-based position error variance grows with elapsed time and distance traveled, generally faster than linearly due to compounding heading error — a small heading error early in a trajectory causes subsequent linear displacement to be integrated in a slightly wrong direction, and this effect compounds over the trajectory.

### Odometry Calibration

Because wheel diameter and track width uncertainty introduce systematic (rather than random) scale errors, empirical calibration of these parameters against a known ground-truth reference is standard practice before relying on wheel odometry for navigation.

**Common calibration procedure (UMBmark-style approach)**:

1. Command the robot to traverse a known, closed-loop trajectory (e.g., a square path of known dimensions) multiple times in both clockwise and counterclockwise directions.
2. Measure the actual final position/heading error (the discrepancy between the robot's true return-to-start position and its odometry-estimated position) for each trial.
3. Use the systematic pattern of error across clockwise versus counterclockwise trials to separately estimate and correct for wheel diameter mismatch (unequal actual wheel diameters between left and right) and track width calibration error, since these two error sources produce characteristically different error signatures depending on turn direction.

[Inference] This calibration methodology, commonly associated with the published UMBmark procedure, is a widely referenced standard approach for systematic differential-drive odometry calibration; specific implementation details and correction formulas should be consulted from the original published methodology or a current robotics middleware's (e.g., ROS/ROS 2) odometry calibration documentation.

### Pipeline Implementation Considerations

- **Sampling rate selection**: Higher encoder sampling/processing rates reduce Euler integration error and improve responsiveness for control loops depending on real-time odometry, but increase computational and communication bus load (see Cost, Power, and Integration Tradeoffs); a common practical range for mobile robot odometry update rates is on the order of tens to a few hundred Hz, though the appropriate rate is platform- and application-specific.
- **Encoder interface hardware**: Dedicated quadrature decoder hardware (available in many microcontroller peripherals or as a dedicated IC) offloads the 4x quadrature decoding process from software, reducing the risk of missed counts at high wheel speeds compared to a purely software-based polling approach — directly relevant to the dropout fault mode discussed under Sensor Fault Modes, since missed encoder transitions manifest as a form of silent undercounting rather than an explicit fault flag.
- **Encoder resolution vs. maximum wheel speed tradeoff**: Higher-resolution encoders provide finer displacement quantization but generate a higher pulse rate at a given wheel speed, potentially exceeding a given decoder interface's maximum count rate at high robot speeds; encoder and interface selection should be verified against the platform's maximum expected wheel angular velocity.
- **Fusion with other sensors**: As established under Sensor Fault Modes and Multi-Modal Fusion Architectures for Autonomous Systems, wheel odometry's unbounded drift and susceptibility to wheel-slip error generally motivate fusing odometry with an IMU (for improved short-term heading accuracy) and, where available, an absolute reference (GNSS, visual/LiDAR-based localization) for long-term drift correction, rather than relying on wheel odometry as a standalone localization source for extended operation.

### Worked Example: Odometry Pipeline for a Small Differential-Drive Robot

**Scenario**: A small differential-drive robot uses two 500 PPR quadrature encoders (2000 counts/rev after 4x decoding), 100 mm diameter wheels, and a 250 mm wheel track width, sampled at 50 Hz.

**Pipeline steps per sample cycle (20 ms interval)**:

1. Read accumulated encoder counts for both wheels since the last sample; compute $\Delta\text{counts}_L$ and $\Delta\text{counts}_R$.
2. Convert each wheel's count change to linear displacement: $d = (\Delta\text{counts}/2000) \times \pi \times 100\text{mm}$.
3. Compute robot-frame linear and angular displacement using the differential-drive kinematic equations: $\Delta s = (d_R + d_L)/2$, $\Delta\theta = (d_R - d_L)/250\text{mm}$.
4. Integrate into the global pose estimate using the exact arc-based integration formulas (justified here given the relatively low 50 Hz sampling rate relative to the robot's potential angular velocity during turns).
5. Publish the updated pose estimate (and typically an accompanying covariance estimate reflecting accumulated uncertainty) to the robot's state estimation/navigation stack, where it is fused with IMU and other available sensors per the multi-modal fusion architecture in use.

**Outcome**: [Inference] This represents a standard, widely-implemented wheel odometry pipeline structure for small-to-medium differential-drive robots; specific parameter values (sampling rate, encoder resolution, wheel geometry) and the choice between Euler and exact integration should be selected based on the specific platform's dynamics, required accuracy, and available computational resources.

### Key Points

- Quadrature encoding with 4x decoding is the standard method for determining both direction and magnitude of wheel rotation from a two-channel incremental encoder.
- The differential-drive kinematic model converts individual wheel displacements into robot-frame linear and angular displacement, which is then integrated (via simple Euler or more accurate arc-based methods) to update the robot's estimated global pose.
- Odometry error sources include wheel slip (a fundamental dead-reckoning limitation), systematic wheel diameter/track width calibration error, and standard encoder fault modes (bias, drift, noise, dropout); position error variance grows faster than linearly with time due to compounding heading error.
- Empirical calibration procedures (e.g., UMBmark-style closed-loop trajectory testing) are standard practice for correcting systematic wheel diameter and track width scale errors before relying on wheel odometry for navigation.
- Wheel odometry's inherent unbounded drift generally motivates fusion with IMU and, where available, absolute positioning references, consistent with the multi-modal fusion and graceful degradation principles established earlier in this curriculum.

**Next Steps**

- UMBmark Systematic Odometry Calibration Procedure in Detail
- Quadrature Decoder Hardware Selection and Interface Design
- Differential-Drive vs. Other Kinematic Models (Ackermann, Omnidirectional, Mecanum)
- Odometry Covariance Estimation for Kalman Filter Fusion
- Wheel Slip Detection and Compensation Techniques
- ROS/ROS 2 Odometry Message Conventions and Implementation Practices