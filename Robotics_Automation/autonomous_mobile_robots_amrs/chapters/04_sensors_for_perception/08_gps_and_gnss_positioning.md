## GPS and GNSS Positioning


### Overview

Global Navigation Satellite Systems (GNSS) are satellite-based radionavigation systems that provide absolute position, velocity, and time (PVT) estimates anywhere on Earth with sky visibility. GPS (Global Positioning System) is the United States' GNSS constellation and the most widely referenced term, but GNSS is the umbrella category encompassing GPS alongside other national constellations. For Autonomous Mobile Robots (AMRs) operating outdoors, GNSS is typically the primary source of global (world-frame) position, used to anchor local odometry and SLAM estimates against drift and to support global path planning.

### GNSS Constellations

| Constellation | Operator | Frequency Bands (approx.) |
| --- | --- | --- |
| GPS | United States | L1, L2, L5 |
| GLONASS | Russia | L1, L2 |
| Galileo | European Union | E1, E5, E6 |
| BeiDou | China | B1, B2, B3 |

Modern multi-constellation receivers track satellites from several of these systems simultaneously, increasing the number of visible satellites and improving positioning robustness, especially in partially obstructed environments (urban canyons, tree cover).

### Core Principle: Trilateration

A GNSS receiver computes its position by measuring the time it takes for radio signals to travel from multiple satellites (with precisely known orbital positions) to the receiver. Each measured travel time is converted into a pseudorange:

$$\rho = c \cdot (t_{received} - t_{transmitted})$$

Where $\rho$ is the pseudorange, $c$ is the speed of light, and the time difference includes both true signal travel time and clock error. With at least four satellites in view, the receiver can solve simultaneously for its 3D position $(x, y, z)$ and its own clock bias $\delta t$, since the receiver clock is not synchronized to the atomic clocks onboard the satellites.

**Key Points**

- A minimum of 4 satellites is required to resolve a 3D position fix; fewer satellites yield degraded or 2D-only solutions.
- Position accuracy depends heavily on satellite geometry, quantified by Dilution of Precision (DOP): a low DOP value (satellites spread widely across the sky) yields better accuracy than a high DOP value (satellites clustered together).
- Standalone (uncorrected) GPS typically provides 2–5 meter accuracy under open-sky conditions — insufficient for many precision AMR navigation tasks without augmentation.

### Sources of Positioning Error

| Error Source | Description |
| --- | --- |
| Ionospheric delay | Charged particles in the ionosphere slow signal propagation, varying with time of day and solar activity |
| Tropospheric delay | Water vapor and atmospheric density near Earth's surface introduce additional delay |
| Multipath | Signals reflecting off buildings, terrain, or the robot's own chassis before reaching the antenna, corrupting range measurements |
| Satellite clock/ephemeris error | Small inaccuracies in the broadcast satellite position/timing data |
| Receiver noise | Thermal and quantization noise in the receiver's signal-tracking hardware |
| Dilution of Precision (DOP) | Geometric arrangement of visible satellites amplifying the effect of the above errors |

Multipath is a particularly significant concern for ground-based AMRs operating near buildings, walls, or dense vegetation, since reflected signals arrive later than direct signals and bias the pseudorange measurement.

### Augmentation and Correction Techniques

Standalone GNSS accuracy is often inadequate for AMR tasks like lane-level outdoor navigation or precision docking. Several correction techniques improve accuracy:

#### Differential GPS (DGPS)

A fixed, precisely surveyed ground reference station computes the discrepancy between its known position and its GNSS-derived position, then broadcasts this correction to nearby rover receivers. Since atmospheric and satellite clock errors are spatially correlated over short baselines, this can reduce error to approximately sub-meter to 1–3 meter levels depending on the correction service.

#### Real-Time Kinematic (RTK)

RTK uses carrier-phase measurements (the phase of the GNSS carrier wave itself, rather than just the coarser pseudorange code) combined with corrections from a base station to resolve integer carrier-phase ambiguities. This enables centimeter-level positioning accuracy in real time, making RTK the standard choice for precision outdoor AMR applications such as agricultural robots and autonomous mowers.

**Requirements for RTK:**

- A base station at a known, surveyed location (or a network RTK / NTRIP correction service)
- A low-latency correction data link (radio, cellular, or internet-based NTRIP stream) between base and rover
- Sufficient satellite visibility on both base and rover receivers to maintain a fixed integer ambiguity solution

#### Satellite-Based Augmentation Systems (SBAS)

Regional systems such as WAAS (North America) or EGNOS (Europe) broadcast correction data via geostationary satellites, improving accuracy to roughly 1–2 meters without requiring a local base station. This is a coarser alternative to RTK, useful where centimeter accuracy is unnecessary.

#### Precise Point Positioning (PPP)

Uses highly accurate satellite orbit and clock correction data (distributed via satellite or internet) without needing a nearby local base station, at the cost of a longer convergence time to reach high accuracy compared to RTK.

### GNSS/INS Sensor Fusion

Because raw GNSS updates arrive at relatively low rates (typically 1–20 Hz) and can drop out entirely (tunnels, dense canopy, urban canyons), AMRs commonly fuse GNSS with an Inertial Measurement Unit (IMU) and wheel odometry using an Extended Kalman Filter (EKF) or similar estimator:

```mermaid
flowchart LR
    A[GNSS Receiver] -->|Position, low rate,<br/>can dropout| D[Sensor Fusion<br/>EKF / UKF]
    B[IMU] -->|Orientation, acceleration,<br/>high rate| D
    C[Wheel Odometry] -->|Relative motion,<br/>high rate| D
    D --> E[Fused Global Pose Estimate]
    E --> F[Navigation Stack:<br/>Path Planning, Control]
```

This fusion allows the system to maintain a continuous, high-rate pose estimate even during brief GNSS outages, using the IMU/odometry for short-term dead-reckoning, while GNSS periodically corrects accumulated drift. Robot Operating System (ROS) packages such as `robot_localization` implement this EKF/UKF-based fusion pattern commonly used in AMR stacks.

### GNSS-Denied Environments

GNSS is fundamentally unavailable or unreliable indoors, underground, underwater, and in dense urban canyons due to signal blockage and severe multipath. AMRs intended for indoor or mixed indoor/outdoor operation typically treat GNSS as one input among several localization sources (alongside LiDAR-based SLAM, visual odometry, or UWB positioning), with the navigation stack switching or blending localization sources based on GNSS signal quality metrics (e.g., number of satellites tracked, HDOP value, fix type).

### Example: Interpreting a GGA Sentence (NMEA 0183)

GNSS receivers commonly output position data as NMEA sentences over serial. A GGA sentence provides fix data:



```
$GPGGA,123519,4807.038,N,01131.000,E,1,08,0.9,545.4,M,46.9,M,,*47
```

| Field | Value | Meaning |
| --- | --- | --- |
| Time | 123519 | 12:35:19 UTC |
| Latitude | 4807.038,N | 48°07.038' N |
| Longitude | 01131.000,E | 11°31.000' E |
| Fix quality | 1 | GPS fix (1 = standard GPS, 2 = DGPS, 4 = RTK fixed, 5 = RTK float) |
| Satellites used | 08 | 8 satellites in solution |
| HDOP | 0.9 | Horizontal dilution of precision (low = good geometry) |
| Altitude | 545.4,M | Altitude above mean sea level, meters |

The fix quality field is especially relevant for AMR software: a navigation stack should treat fix quality 4 (RTK fixed) with high confidence, while degrading trust in the GNSS input or falling back to other localization sources when fix quality drops to 1 or 0.

### Comparison to Other Localization Methods

| Method | Reference Frame | Accuracy | Availability |
| --- | --- | --- | --- |
| Standalone GNSS | Global (absolute) | 2–5 m | Outdoor, open sky |
| RTK GNSS | Global (absolute) | 1–2 cm | Outdoor, open sky, requires correction link |
| LiDAR SLAM | Local, relative to map | cm-level (relative) | Indoor/outdoor, requires structured environment |
| Visual Odometry | Local, relative | Drifts over time | Requires visual texture and lighting |
| UWB | Local, relative to anchors | 10–30 cm | Requires anchor infrastructure |

### Common Failure Modes

- **Signal blockage**: tunnels, parking garages, dense forest canopy, and urban canyons cause partial or total loss of fix.
- **Multipath near structures**: AMRs operating close to buildings or metal structures (e.g., in warehouses with outdoor yards) experience elevated position noise.
- **RTK ambiguity loss**: temporary signal obstruction can cause an RTK solution to drop from "fixed" to "float" or "standalone," instantaneously degrading accuracy by orders of magnitude; the navigation stack must handle this transition gracefully. [Inference] Re-acquisition time to regain a fixed solution is environment- and receiver-dependent.
- **Antenna placement**: mounting the GNSS antenna with an obstructed sky view (e.g., beneath a sensor mast or robot chassis overhang) degrades satellite visibility and DOP.

**Related Topics**

- Real-Time Kinematic (RTK) correction networks and NTRIP
- Extended Kalman Filter (EKF) sensor fusion for localization
- Inertial Measurement Units (IMUs) for dead reckoning
- LiDAR-based SLAM for GNSS-denied navigation
- Ultra-wideband (UWB) indoor positioning
- Robot Operating System (ROS) `robot_localization` package
- Global vs. local path planning architectures