## Indoor Localization Technologies


### Overview

Indoor localization technologies encompass the range of sensing approaches used to determine an Autonomous Mobile Robot (AMR)'s position within indoor environments, where GNSS-based positioning is fundamentally unavailable due to signal blockage by building structures, as established under GPS and GNSS positioning. Because no single indoor technology provides a universally ideal combination of accuracy, cost, infrastructure requirements, and coverage, practical AMR deployments typically select from — or combine — several distinct indoor localization approaches based on the specific requirements and constraints of the deployment environment.

### Why Indoor Localization Requires Different Approaches Than Outdoor

**Key Points**

- GNSS relies on line-of-sight reception from orbiting satellites, which is blocked by roofs, walls, and building structure, making it unavailable or severely degraded for most indoor spaces.
- Indoor environments often present different structural characteristics than outdoor spaces — enclosed corridors, repetitive room layouts, multi-floor structures — that influence which localization techniques are most effective.
- Indoor deployments frequently have the practical option of installing dedicated localization infrastructure (beacons, fiducial markers, wire guides) within the facility, an option generally unavailable for large-scale outdoor operation, expanding the feasible technology set beyond what onboard-sensor-only approaches (SLAM, dead reckoning) can provide alone.

### Categories of Indoor Localization Technology

#### SLAM-Based Localization (No Dedicated Infrastructure)

As covered extensively in the Mapping and Localization chapters of this course, building or using a pre-built map (via occupancy grid mapping, feature-based mapping, or 3D mapping) combined with Monte Carlo Localization or scan matching techniques allows a robot to localize using only onboard sensors (LiDAR, cameras) without requiring any dedicated indoor positioning infrastructure at all.

**Key Points**

- This approach requires no facility modification, making it attractive where installing dedicated infrastructure is impractical or undesirable.
- Accuracy and reliability depend on sufficient environmental structure (as discussed under scan matching techniques and Monte Carlo Localization) — long, uniform corridors or highly repetitive layouts can degrade localization confidence without additional infrastructure or complementary techniques.
- Requires an accurate, pre-built or continuously maintained map (see dynamic environment mapping for handling changes over time), meaning map quality directly bounds achievable localization accuracy.

#### Ultra-Wideband (UWB)

UWB uses fixed anchor units installed at known, surveyed positions throughout the facility, communicating with a mobile UWB tag on the robot via short-duration radio pulses, with position determined through precise time-of-flight ranging (trilateration), as introduced under landmark-based localization.

| Property | Detail |
| --- | --- |
| Typical accuracy | Approximately 10-30 cm |
| Infrastructure requirement | Fixed anchors installed and surveyed at known positions throughout coverage area |
| Range | Tens of meters per anchor, depending on environment and obstruction |
| Key advantage | Good accuracy without requiring visual line-of-sight (radio penetrates many common indoor materials better than optical sensing) |
| Key limitation | Requires dedicated infrastructure installation and maintenance; anchor placement density affects achievable coverage and accuracy |

#### Wi-Fi and Bluetooth-Based Localization

Using received signal strength (RSSI) or, in more advanced implementations, round-trip time measurements from existing or purpose-deployed Wi-Fi access points or Bluetooth Low Energy (BLE) beacons of known position, a robot can estimate its approximate location through trilateration or fingerprinting-based techniques.

**Key Points**

- **Fingerprinting-based approaches** build a pre-surveyed map of expected signal strength patterns at known locations throughout the facility, then match a robot's currently observed signal strength pattern against this map to estimate its most likely location — generally more robust to signal propagation irregularities than pure trilateration, at the cost of requiring an initial, potentially labor-intensive site survey.
- Wi-Fi/BLE-based localization typically offers considerably coarser accuracy (often room-level or several-meter accuracy) than UWB, making it better suited to coarse zone-level positioning than precise metric navigation.
- A key practical advantage is the potential to leverage existing Wi-Fi infrastructure already installed in many facilities for other purposes, reducing dedicated infrastructure cost compared to UWB, though at a corresponding cost in achievable precision.

#### Fiducial Marker-Based Localization

As discussed under landmark-based localization, visual fiducial markers (AprilTags, ArUco markers) installed at known, surveyed positions provide highly reliable, uniquely identifiable landmarks that a camera-equipped robot can detect and use to compute its pose directly relative to each marker.

**Key Points**

- Provides high data-association reliability (each marker's unique encoded ID resolves the association problem directly) compared to natural visual or geometric feature matching.
- Requires line-of-sight camera visibility to markers, meaning marker placement density and positioning must ensure adequate coverage from the range of poses the robot might occupy.
- Commonly used to complement SLAM-based localization at specific high-precision-requirement locations (e.g., precise docking or charging station alignment) rather than as the sole localization source across an entire facility.

#### Magnetic and Inductive Guidance

As covered in the Sensors for Perception chapter, magnetic tape/marker systems and buried inductive wire guidance provide a fundamentally different indoor positioning paradigm: rather than estimating a continuous pose within open space, these approaches constrain the robot to follow a predefined physical path, with the sensor array directly indicating lateral offset from the guide path rather than an absolute position within a broader map.

**Key Points**

- Well suited to fixed, repeatable routes in industrial settings, offering high reliability and immunity to lighting/visual conditions that can affect camera or LiDAR-based approaches.
- Fundamentally limited to pre-defined path networks rather than supporting free-space navigation, a significant constraint relative to SLAM-based or beacon-based approaches for applications requiring navigational flexibility.

#### Optical Motion Capture Systems

For controlled research, testing, or highly precise industrial applications, fixed overhead camera-based motion capture systems (tracking reflective markers or LED beacons mounted on the robot) can provide extremely high-precision (often sub-centimeter) position and orientation estimates.

**Key Points**

- Generally the most precise indoor localization option available, commonly used as a ground-truth reference system for validating and characterizing the accuracy of other localization approaches discussed throughout this course.
- Requires substantial fixed infrastructure investment (multiple precisely calibrated overhead cameras covering the operational area) and is generally impractical for large-scale or permanent facility-wide deployment, making it far more common in research/testing settings than in production AMR fleets.

### Comparison of Indoor Localization Technologies

```mermaid
flowchart LR
    A["Indoor Localization<br/>Technology Selection"] --> B["No dedicated<br/>infrastructure needed?"]
    B -->|Yes| C["SLAM-based<br/>(LiDAR/visual)"]
    B -->|No, infrastructure<br/>acceptable| D["Accuracy<br/>requirement?"]
    D -->|"Centimeter-level"| E["UWB or<br/>Fiducial Markers"]
    D -->|"Room/zone-level"| F["WiFi/BLE<br/>fingerprinting"]
    D -->|"Fixed, repeatable<br/>path only"| G["Magnetic/Inductive<br/>Guidance"]
```

| Technology | Typical Accuracy | Infrastructure Cost | Line-of-Sight Required | Navigational Flexibility |
| --- | --- | --- | --- | --- |
| SLAM-based (LiDAR/visual) | Centimeter-level (environment-dependent) | None (uses existing structure) | Yes (sensor-dependent) | Full free-space navigation |
| UWB | 10-30 cm | Moderate (anchor installation/survey) | No (radio penetrates most materials) | Full free-space navigation |
| WiFi/BLE fingerprinting | 1-5 m (room/zone level) | Low (can leverage existing infrastructure) | No | Full free-space navigation |
| Fiducial markers | Centimeter-level (near marker) | Low to moderate (marker installation) | Yes | Full free-space navigation (with sufficient marker coverage) |
| Magnetic/inductive guidance | Centimeter-level (along guide path) | Moderate to high (tape/wire installation) | N/A (field-based, not visual) | Fixed path network only |
| Optical motion capture | Sub-centimeter | High (multi-camera infrastructure) | Yes | Full free-space navigation (within camera coverage) |

### Hybrid and Complementary Approaches

**Key Points**

- Most practical AMR deployments combine multiple indoor localization technologies rather than relying on a single source exclusively — for example, using SLAM-based localization as the primary continuous positioning source across the general facility, supplemented by fiducial markers at specific locations requiring higher precision (docking stations, charging points, precise pick/place locations).
- Following the general sensor fusion principles established earlier in this course, combining a continuous but potentially drift-prone source (SLAM, dead reckoning) with an intermittent but drift-free absolute reference (UWB, fiducial markers, WiFi fingerprinting) via an EKF or particle filter framework generally provides more robust overall performance than any single source alone.
- The specific combination and weighting of technologies is typically driven by the facility's specific layout, existing infrastructure, budget constraints, and the precision requirements of the specific tasks the AMR fleet must perform.

### Selection Considerations for AMR Deployment

| Deployment Factor | Favors |
| --- | --- |
| No budget/willingness for dedicated infrastructure installation | SLAM-based localization |
| High-precision docking or manipulation task requirements | Fiducial markers or UWB at specific high-precision locations |
| Very large, open facility with feature-poor regions | UWB or WiFi/BLE infrastructure to supplement SLAM in ambiguous areas |
| Fixed, unchanging, high-reliability route requirements | Magnetic/inductive guidance |
| Existing WiFi infrastructure already installed | WiFi/BLE fingerprinting for coarse positioning, potentially supplemented by finer-grained methods where needed |
| Research, testing, or ground-truth validation needs | Optical motion capture systems |

[Inference] The appropriate technology selection or combination for a specific deployment generally depends on a joint assessment of facility characteristics, budget, required precision, and operational flexibility needs, and is typically determined through deployment-specific evaluation rather than a single universally optimal choice across all indoor AMR applications.

### Common Failure Modes

- **Relying solely on SLAM in feature-poor facilities without infrastructure supplementation**: attempting pure SLAM-based localization in a facility with substantial feature-poor regions (long uniform corridors, large open areas) without any supplementary infrastructure can result in degraded localization confidence precisely in the regions where it matters most.
- **Insufficient UWB/marker infrastructure density**: sparse anchor or marker placement leaving portions of the facility without adequate coverage for reliable positioning in those specific regions.
- **WiFi/BLE fingerprint map staleness**: physical or infrastructure changes to the facility (new equipment, moved access points, structural changes) can invalidate a previously surveyed fingerprint map, degrading fingerprinting-based localization accuracy until the map is re-surveyed.
- **Underestimating infrastructure maintenance burden**: dedicated infrastructure (UWB anchors, fiducial markers, magnetic tape) requires ongoing maintenance (recalibration, marker replacement, tape repair) that is sometimes underestimated during initial technology selection and deployment planning.
- **Mismatched precision expectations**: selecting a coarser technology (e.g., WiFi/BLE fingerprinting) for a task requiring finer precision than that technology can reliably provide, leading to operational failures or requiring an unplanned technology upgrade after initial deployment.

**Related Topics**

- SLAM (Simultaneous Localization and Mapping)
- Monte Carlo Localization
- Landmark-based localization
- Magnetic and inductive line sensors
- GPS and GNSS positioning
- Sensor fusion principles