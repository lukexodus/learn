## GNSS Fundamentals for Robotic Localization


### Overview

Global Navigation Satellite Systems (GNSS) — including GPS (United States), GLONASS (Russia), Galileo (European Union), and BeiDou (China) — provide globally referenced, drift-free absolute position estimates by measuring signal travel time from multiple orbiting satellites. For robotics, GNSS serves as the canonical **absolute** position reference that corrects the unbounded drift inherent to dead-reckoning techniques (wheel odometry, visual/inertial odometry), making it a cornerstone of outdoor mobile robot, UAV, and autonomous vehicle localization stacks — while being fundamentally limited in availability and accuracy in ways that motivate its near-universal fusion with complementary sensors.

### Basic Positioning Principle: Trilateration

**Key Points**

- Each GNSS satellite continuously broadcasts its precise orbital position (ephemeris data) and a precisely timed signal. A GNSS receiver measures the **time of flight** of each satellite's signal and, knowing the signal travels at the speed of light $c$, computes the **pseudorange** (an approximate distance, before correction, to each satellite):

$$\rho = c \cdot (t_{receive} - t_{transmit})$$

- With distance estimates (pseudoranges) to at least four satellites, a receiver can solve simultaneously for its own 3D position **and** clock bias (since receiver clocks are far less precise than the atomic clocks aboard satellites, the unknown clock offset must be solved for as a fourth unknown alongside the three position coordinates) — this is why a minimum of **four satellites in view** is required for a full 3D position-and-time fix, rather than the three that basic trilateration geometry alone would suggest.

$$\rho_i = \sqrt{(x - x_i)^2 + (y - y_i)^2 + (z - z_i)^2} + c \cdot \delta t_{receiver}$$

for each satellite $i$ at known position $(x_i, y_i, z_i)$.

```mermaid
flowchart TD
    S1[Satellite 1 - broadcasts position and time] --> R[GNSS Receiver]
    S2[Satellite 2 - broadcasts position and time] --> R
    S3[Satellite 3 - broadcasts position and time] --> R
    S4[Satellite 4 - broadcasts position and time] --> R
    R --> P[Measure Pseudoranges to Each Satellite]
    P --> Q[Solve for Receiver Position x,y,z and Clock Bias]
    Q --> O[3D Position Fix]
```

### Sources of GNSS Error

**Key Points**

- **Ionospheric and tropospheric delay**: Signals traveling through the ionosphere and troposphere are refracted/delayed relative to free-space propagation, introducing range errors that vary with atmospheric conditions, satellite elevation angle, and time of day — dual-frequency receivers can substantially mitigate ionospheric delay (since the delay is frequency-dependent and can be estimated/cancelled by comparing measurements on two frequencies), which is a key reason dual-frequency receivers generally achieve better accuracy than single-frequency consumer-grade receivers. [Inference: exact accuracy improvement depends on receiver hardware and atmospheric conditions at time of use.]
- **Multipath**: Signals reflecting off nearby buildings, terrain, or other surfaces before reaching the receiver arrive later than the direct-path signal, corrupting the pseudorange measurement — a particularly significant error source in urban environments ("urban canyons") and a major reason GNSS accuracy and reliability degrade substantially near tall structures.
- **Satellite geometry (dilution of precision, DOP)**: The spatial arrangement of visible satellites affects achievable position accuracy independent of individual measurement precision — satellites clustered closely together in the sky (poor geometry) yield higher **Geometric Dilution of Precision (GDOP)** and correspondingly degraded position accuracy, while well-spread satellite geometry yields lower DOP and better achievable accuracy for the same underlying measurement noise.
- **Satellite/receiver clock errors, ephemeris errors, and relativistic effects**: Small residual errors in broadcast satellite position/timing data, and relativistic time dilation effects (both special and general relativistic corrections are applied in GNSS system design due to orbital velocity and altitude), also contribute to overall positioning error, though these are largely corrected at the system/receiver level rather than left to be managed by the end application.
- **Signal blockage/denial**: Indoor environments, dense forest canopy, tunnels, and deliberate jamming/spoofing all can degrade or entirely deny GNSS signal reception — a fundamental availability limitation distinct from accuracy degradation, and the primary motivation for pairing GNSS with dead-reckoning sensors (odometry, IMU) that remain available when GNSS is not.

### Differential and Augmented GNSS Techniques

#### Differential GPS (DGPS)

Uses a stationary reference receiver at a precisely known location to measure the discrepancy between its known position and its GNSS-computed position, then broadcasts this correction to nearby rover receivers — since many error sources (ionospheric/tropospheric delay, satellite clock/ephemeris errors) are spatially correlated over moderate distances, this correction substantially improves rover accuracy, commonly to sub-meter levels depending on baseline distance and correction service used. [Inference: exact achievable accuracy depends on specific service, baseline distance, and receiver hardware; consult the specific DGPS/augmentation service provider's documentation for current performance specifications.]

#### Real-Time Kinematic (RTK) GNSS

Uses **carrier-phase** measurements (rather than only the coarser code/pseudorange measurements) combined with a nearby reference station's corrections, resolving carrier-phase ambiguities to achieve substantially higher accuracy than code-based DGPS — commonly cited as achieving centimeter-level accuracy under good conditions, making RTK a standard technique for precision robotic applications (precision agriculture, surveying robots, precision landing UAVs). [Unverified: specific achievable accuracy figures depend heavily on baseline distance to base station, satellite geometry, and multipath conditions at the time of operation; treat commonly cited centimeter-level figures as representative rather than guaranteed under all conditions.]

**Key Points**

- RTK requires either a dedicated local base station (with a known surveyed position) within a limited range of the rover, or a network-based correction service — the correction quality and achievable accuracy generally degrade as the baseline distance between base and rover increases.
- RTK's ambiguity-resolution process ("fixing" the integer carrier-phase ambiguity) can take a variable amount of time after a signal reacquisition or loss event, and receivers report a **fix status** (typically categorized as no-fix, float, or fixed/RTK-fixed) indicating current solution quality — robotic systems relying on RTK typically monitor this fix status and treat float or no-fix conditions as lower-confidence position estimates in their fusion architecture. [Inference: exact status categorization and terminology vary by receiver manufacturer.]

#### Satellite-Based Augmentation Systems (SBAS)

Regional satellite-based correction systems (e.g., WAAS in North America, EGNOS in Europe) broadcast wide-area differential corrections via additional geostationary satellites, improving accuracy over standalone GNSS without requiring a local base station, though generally offering less accuracy improvement than RTK. [Unverified: specific regional system names, current operational status, and achievable accuracy should be verified against current official documentation, as SBAS system coverage and specifications can change.]

### GNSS/INS Integration

**Key Points**

- GNSS position updates are commonly fused with an Inertial Navigation System (INS, i.e., IMU-based dead reckoning) via an Extended Kalman Filter or similar estimator — this is a direct, canonical instance of the redundancy/complementarity sensor fusion rationale: GNSS provides drift-free but relatively low-rate (and occasionally unavailable) absolute position, while the IMU provides high-rate, continuously available motion information that bridges GNSS outages and smooths GNSS's inherent measurement noise between updates.
- During GNSS signal loss (tunnels, dense urban canyons, indoor transitions), a GNSS/INS-fused system gracefully degrades to pure inertial dead reckoning, accumulating drift at the IMU's characteristic drift rate until GNSS signal reacquisition allows the filter to correct accumulated error — the practical benefit of fusion over either sensor alone is precisely this graceful-degradation and drift-correction behavior.
- **Loosely coupled** GNSS/INS integration fuses computed GNSS position fixes with INS estimates as independent measurements; **tightly coupled** integration instead fuses raw GNSS pseudorange/carrier-phase measurements directly with the INS state estimate, allowing useful position information to be extracted even when fewer than four satellites are visible (a condition under which a standalone GNSS receiver could not compute any position fix at all) — a capability specific to tightly coupled architectures and a key reason they are preferred in demanding urban/obstructed environments. [Inference: this reflects a widely cited general capability of tightly coupled architectures; exact performance benefit is scenario- and implementation-dependent.]

```mermaid
flowchart LR
    A[GNSS Receiver] --> B[Position Fix or Raw Pseudorange/Carrier-Phase Measurements]
    C[IMU] --> D[High-Rate Inertial Propagation]
    B --> E[Fusion Estimator - EKF or Factor Graph]
    D --> E
    E --> F[Fused Pose Estimate]
    F -.corrects.-> D
    G[GNSS Signal Loss] -.triggers.-> H[Graceful Degradation to Pure Inertial Dead Reckoning]
    H --> F
```

### Coordinate Frames and Practical Integration Considerations

**Key Points**

- GNSS receivers typically report position in a geodetic frame (latitude, longitude, altitude, commonly referenced to the WGS84 ellipsoid) — robotic navigation stacks generally convert this to a local Cartesian frame (e.g., via a local tangent-plane projection such as ENU — East-North-Up, or UTM) before fusing with odometry/IMU data expressed in a local Cartesian frame, since directly mixing geodetic and Cartesian representations in an estimator is impractical.
- **Antenna placement and lever-arm correction**: The GNSS antenna's physical location on the robot is typically offset from the robot's reference frame origin (e.g., its IMU or center of mass) — this fixed offset ("lever arm") must be accounted for in the fusion estimator, particularly significant during rotation, since a lever arm causes the antenna to trace a different path than the robot's reference point during turns.
- **Update rate mismatch**: Consumer/standard GNSS receivers typically report fixes at a much lower rate (often 1–10 Hz) than IMU sampling rates (often 100+ Hz) or odometry update rates — the fusion estimator must correctly handle this asynchronous, lower-rate absolute correction arriving amid otherwise continuous high-rate relative motion updates, a standard multi-rate sensor fusion consideration.
- **Heading determination from GNSS**: A single GNSS receiver alone does not directly measure heading/orientation — heading is sometimes inferred indirectly from the direction of travel between successive position fixes (unreliable at low speed or when stationary), or determined more robustly using a **dual-antenna GNSS heading system** (measuring the vector between two antennas at a known fixed baseline) or by fusion with a magnetometer/IMU, since GNSS position alone is fundamentally insufficient for direct orientation sensing. [Inference: specific heading-determination approach and achievable accuracy is system-dependent.]

### Related Topics

- Wheel Odometry and Dead Reckoning
- The Kalman Filter and Extended Kalman Filter for GNSS/INS Fusion
- RTK GNSS and Precision Positioning for Robotics
- Visual-Inertial Odometry as a GNSS-Denied Localization Alternative
- Coordinate Frame Transformations (Geodetic, ECEF, ENU, UTM)
- Rationale for Sensor Fusion: Redundancy and Complementarity
- Dilution of Precision and Satellite Geometry Effects on Positioning Accuracy