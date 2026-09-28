## INS and GNSS Integration


### Overview

INS/GNSS integration fuses an Inertial Navigation System (a dead-reckoning system based on integrating accelerometer and gyroscope measurements) with Global Navigation Satellite System position/velocity measurements to produce a continuous, high-rate, drift-corrected navigation solution. It is the canonical real-world implementation of the redundancy/complementarity sensor fusion rationale in outdoor robotics and aerospace navigation: the INS supplies continuous, high-bandwidth motion estimates that bridge GNSS's lower update rate and occasional signal loss, while GNSS supplies the absolute, non-drifting position (and often velocity) reference that bounds the INS's otherwise unbounded error growth.

### Inertial Navigation Systems: A Brief Recap

**Key Points**

- A strapdown INS integrates gyroscope-measured angular rates to track orientation, and uses that orientation to resolve accelerometer-measured specific force into a navigation frame, subtracts gravity, and double-integrates the result to obtain velocity and position — a chain of successive integrations that causes even small sensor errors (bias, noise, scale-factor error) to compound rapidly into large position error over time, particularly through the double integration of acceleration into position.
- Because of this rapid, compounding error growth, an INS operating alone is unsuitable for extended-duration absolute positioning without external correction, regardless of instrument grade — even high-grade (expensive, low-noise, low-drift) inertial sensors eventually accumulate significant drift absent periodic correction, though higher-grade sensors drift more slowly and can tolerate longer intervals between corrections than lower-grade MEMS sensors. [Inference: exact drift-rate-to-cost relationship depends on specific sensor specifications and is not a fixed universal figure.]

### Integration Architectures

#### Loosely Coupled Integration

The INS and GNSS receiver each independently compute their own navigation solution (position, and often velocity); the GNSS-derived position/velocity fix is then treated as a measurement input to a Kalman filter that estimates and corrects INS error states.

```mermaid
flowchart TD
    A[IMU Raw Measurements] --> B[INS Mechanization - integrate to position, velocity, attitude]
    C[GNSS Receiver] --> D[GNSS Position/Velocity Fix]
    B --> E[Error-State Kalman Filter]
    D --> E
    E --> F[Estimated INS Errors: position, velocity, attitude, biases]
    F -.feedback correction.-> B
    E --> G[Corrected Navigation Solution]
```

**Key Points**

- Loosely coupled architectures are relatively simple to implement, since the GNSS receiver's internal position-solution computation is treated as a "black box" — the fusion filter only needs the receiver's output fix, not its internal pseudorange measurements.
- A significant limitation: if fewer than four satellites are visible (an insufficient number for the GNSS receiver to compute a standalone position fix at all), a loosely coupled system receives **no usable GNSS update whatsoever** during that interval, even though partial information (e.g., pseudoranges to the 2–3 satellites that are visible) might still be informative — this "all or nothing" characteristic is the primary structural weakness of loose coupling relative to tight coupling.

#### Tightly Coupled Integration

Raw GNSS measurements (pseudoranges, and often carrier-phase and Doppler/delta-range measurements) are fused directly with the INS state within a single joint estimator, rather than first being reduced to an independent position/velocity fix.

**Key Points**

- Because tight coupling operates on raw per-satellite measurements rather than a computed fix, it can extract useful positioning information even when fewer than four satellites are visible — a key practical advantage in GNSS-challenged environments (urban canyons, under partial canopy, near terrain masking) where a loosely coupled system would receive no update at all during the same interval. [Inference: reflects a widely cited general capability of tight coupling; exact benefit magnitude is scenario-dependent.]
- Tight coupling also enables the INS-predicted state to assist GNSS signal tracking/reacquisition (since the filter's current state prediction narrows the expected pseudorange/Doppler search space for the GNSS receiver's tracking loops) — a bidirectional information flow not available in loosely coupled architectures, where the two subsystems operate independently of one another's internal state.
- Implementation complexity is higher than loose coupling, since it requires access to and correct modeling of raw GNSS observables (including their specific error characteristics — ionospheric delay, multipath, receiver clock behavior) within the fusion filter, rather than trusting the GNSS receiver's own internal solution.

#### Deeply/Ultra-Tightly Coupled Integration

An even closer integration where the INS-predicted trajectory directly assists the GNSS receiver's signal tracking loops (carrier and code tracking) at the signal-processing level, rather than only at the navigation-solution level.

**Key Points**

- This architecture can improve GNSS signal tracking robustness under high dynamics or in signal environments challenged by jamming/interference, since the INS-derived prediction helps the tracking loops maintain lock under conditions that might otherwise cause loss of signal tracking — but it requires deep access to and modification of the GNSS receiver's internal tracking-loop implementation, making it considerably more specialized and less commonly available in commercial off-the-shelf systems than loose or tight coupling. [Unverified: current commercial availability and typical use cases should be verified against current receiver/system documentation, as this is a more specialized integration category than the other two.]

### Error-State Formulation

**Key Points**

- A common and standard practice in INS/GNSS Kalman filtering is to estimate the **error state** (small deviations in position, velocity, attitude, and sensor biases from the INS's own nominal mechanization solution) rather than the full state directly — since these error quantities are typically small, they are well-approximated by linear dynamics even when the underlying true navigation quantities (especially attitude) are not, making the error-state formulation better suited to the EKF's linear-Gaussian assumptions than a direct full-state formulation would be.
- The estimated error state is used to correct the INS's own separately maintained (nonlinearly, directly integrated) nominal solution via a feedback correction step, after which the error state is reset to zero (or near-zero) for the next filter cycle — this "error-state feedback" design pattern is widely used across INS/GNSS, visual-inertial odometry, and other inertial-sensor-fusion systems for the same underlying linearization-accuracy reason.

### Kalman Filter State Vector (Typical)

A representative INS/GNSS error-state Kalman filter state might include:

$$\delta X = \left[ \delta p, \; \delta v, \; \delta \psi, \; b_a, \; b_g \right]$$

where $\delta p$, $\delta v$ are position and velocity errors, $\delta \psi$ is the (small-angle) attitude error, and $b_a$, $b_g$ are accelerometer and gyroscope biases, estimated and continuously corrected using GNSS updates.

**Key Points**

- Estimating and correcting IMU biases online (rather than treating them as fixed, factory-calibrated constants) is essential in practice, since real biases drift with temperature and time — the GNSS correction signal is what allows the filter to continuously re-estimate these biases, directly improving INS accuracy during any subsequent GNSS-denied interval by ensuring the INS mechanization starts that interval with better-calibrated bias estimates.

### Practical Example: Simplified Error-State Prediction/Correction Cycle (Conceptual)

```python
import numpy as np

def ins_gnss_correction(error_state, error_cov, gnss_position, ins_position,
                          H, R):
    """
    error_state: current error-state estimate (e.g., [dp, dv, dpsi, ba, bg])
    error_cov: current error-state covariance
    gnss_position: GNSS-measured position
    ins_position: INS-mechanized (uncorrected) position
    H: measurement matrix mapping error state to position-error observable
    R: GNSS measurement noise covariance
    """
    # Innovation: discrepancy between INS and GNSS positions
    innovation = gnss_position - ins_position

    S = H @ error_cov @ H.T + R
    K = error_cov @ H.T @ np.linalg.inv(S)

    error_state_updated = error_state + K @ (innovation - H @ error_state)
    error_cov_updated = (np.eye(len(error_state)) - K @ H) @ error_cov

    return error_state_updated, error_cov_updated

# After this correction, error_state_updated is fed back to correct the
# INS mechanization's nominal position/velocity/attitude/bias estimates,
# and the error state is typically reset toward zero for the next cycle.
```

**Key Points**

- This simplified example illustrates the essential structure — GNSS position minus INS position forms the innovation driving the error-state correction — but production implementations must also handle the lever-arm offset between the GNSS antenna and IMU reference point, and (for tightly coupled systems) would use raw per-satellite pseudorange residuals rather than a single already-computed GNSS position difference.

### GNSS-Denied Operation and Graceful Degradation

**Key Points**

- During GNSS outages (tunnels, dense urban canyons, jamming, indoor transitions), a well-designed INS/GNSS system continues operating on pure inertial mechanization, with position accuracy degrading (drifting) at a rate determined by the specific IMU's grade and the duration of the outage — the practical value of the integration lies precisely in this graceful degradation, rather than an outright loss of navigation capability, compared to a GNSS-only system that would simply stop providing any position output.
- Upon GNSS signal reacquisition, the filter incorporates the new GNSS measurement(s) to correct the accumulated drift — the size of the resulting correction reflects how much the INS solution drifted during the outage, and a sudden large correction (if GNSS reacquisition follows a long outage) can produce a visible discontinuity/jump in the reported navigation solution unless the system is specifically designed to smooth this transition. [Inference: smoothing/transition-handling approach is implementation-specific.]

### Related Topics

- GNSS Fundamentals for Robotic Localization
- Strapdown Inertial Navigation and IMU Mechanization
- The Kalman Filter and Error-State Kalman Filter Formulations
- Visual-Inertial Odometry as a Complementary GNSS-Denied Technique
- IMU Bias Modeling, Calibration, and Allan Variance Analysis
- Rationale for Sensor Fusion: Redundancy and Complementarity
- RTK GNSS and High-Precision Positioning Integration