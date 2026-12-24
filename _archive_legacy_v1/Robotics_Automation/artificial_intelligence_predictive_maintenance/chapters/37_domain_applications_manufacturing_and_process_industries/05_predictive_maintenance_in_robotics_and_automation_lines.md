## Predictive Maintenance in Robotics and Automation Lines

### Overview

Robotic manipulators and the automation lines they populate (welding cells, pick-and-place stations, palletizing systems, AGV/AMR fleets) introduce a PdM scope centered on multi-axis servo actuators, harmonic/cycloidal gear reducers, end-effector tooling, and the coordinated timing between multiple robots and conveyance equipment on a synchronized line.

### Failure Modes Specific to Robotic Systems

- **Harmonic drive / cycloidal reducer wear**: The dominant failure point in most articulated robot joints; wear manifests as increased backlash, positioning error, and characteristic vibration at frequencies tied to the reducer's internal wave-generator and flexspline geometry rather than simple shaft rotation.
- **Servo motor and encoder degradation**: Winding insulation breakdown, brush wear (in older brushed designs), and encoder signal drift causing positioning inaccuracy independent of mechanical wear.
- **Timing belt and cable/harness wear**: Repeated flexing in robot arm cable carriers (dress packs) leads to conductor fatigue and intermittent signal faults, often the least predictable failure mode due to its binary (works/doesn't work) rather than gradual nature.
- **End-effector and gripper wear**: Pneumatic/electric gripper actuator wear, vacuum cup degradation, tool-changer coupling wear — often the highest-frequency-cycling component on the arm.
- **Base and joint bearing wear**: Similar to general rotating-machinery bearing degradation but concentrated at each of the robot's typically 6 joints, each with distinct load profiles depending on arm configuration and payload.
- **Line-level synchronization drift**: Conveyor, robot, and fixture timing drifting out of tolerance due to any single component's mechanical wear, producing collision risk or missed-pick errors even when no individual robot component has failed outright.

### Sensing Architecture

**Key Points:**

- **Robot controller-native signals**: Most industrial robot controllers (Fanuc, ABB, KUKA, Yaskawa) expose per-joint servo current, position command vs. actual position (following error), joint torque estimates, and cycle time via vendor APIs or standard protocols.
- **External vibration sensors**: Mounted at joint housings, particularly at the wrist and forearm joints carrying the highest duty cycles, to capture harmonic drive wear signatures at higher resolution than controller-native sampling typically provides.
- **Current/torque signature analysis**: Servo motor current during defined reference motions (a fixed test trajectory run periodically, analogous to CNC reference-cycle following-error trending) isolates joint-specific mechanical degradation from payload or programmed-path variation.
- **End-of-arm tooling sensors**: Force/torque sensors at the wrist, pressure sensors on pneumatic grippers, and vacuum sensors on suction end-effectors, primarily for process verification but reusable for tooling wear trending.
- **Line-level PLC/SCADA data**: Cycle time per station, fault/alarm logs, and conveyor speed data provide line-level context that individual robot sensors cannot capture alone.

```mermaid
flowchart TD
    A[Robot Controller Servo Data] --> F[Per-Joint Feature Extraction]
    B[External Joint Accelerometers] --> F
    C[End-Effector Force/Pressure Sensors] --> F
    D[Line PLC Cycle Time Data] --> G[Line-Level Synchronization Analysis]
    F --> H[Harmonic Drive Wear Model]
    F --> I[Servo/Encoder Health Model]
    G --> J[Line Timing Drift Detection]
    H --> K[Per-Robot Health Dashboard]
    I --> K
    J --> K
    K --> L[MES/CMMS Work Order]
```

### Feature Engineering for Robotic Joints

**Reference-trajectory following error** (analogous to CNC servo trending, applied per joint):

$$e_j(t) = \theta_{cmd,j}(t) - \theta_{actual,j}(t)$$

Running a fixed reference motion (unloaded, at a consistent point in the shift) and trending RMS following error per joint $j$ over time isolates mechanical degradation (harmonic drive backlash, bearing wear) from payload- or program-induced variation.

**Harmonic drive wear frequency signature**: Harmonic drives introduce characteristic vibration components related to the wave generator's elliptical bearing rotation and the flexspline-circular spline meshing frequency, distinct from simple gear-mesh frequencies in conventional gearboxes; envelope-spectrum analysis (as used for rolling-element bearings generally) is commonly applied to isolate these signatures from broadband joint vibration. [Inference: exact characteristic frequency formulas are reducer-model-specific and typically require the manufacturer's gear ratio and tooth-count specifications rather than a single universal equation.]

**Cycle time drift**: Per-station cycle time trending against a control baseline; gradual cycle-time increase across repeated identical cycles (with payload and program held constant) is a robust aggregate health indicator, since it integrates the combined effect of all degrading joints without requiring per-joint sensor instrumentation.

**Torque/current asymmetry**: Comparing commanded vs. actual torque (or current) at matched points in a repeated trajectory; a joint requiring increasing current to achieve the same commanded torque profile indicates rising mechanical friction or reducer wear.

### Model Approaches

**Anomaly detection on multi-joint feature vectors**:

- Autoencoder or PCA-based models trained on healthy-state per-joint feature vectors (following error, current, vibration) across a reference trajectory, flagging deviations without requiring labeled failure data per joint — a common starting approach given how rarely individual robot joints fail to the point of generating labeled run-to-failure datasets.

**RUL estimation for harmonic drives**:

- Degradation-curve fitting on trended backlash or following-error metrics, since harmonic drive wear (once past initial break-in) tends to follow a monotonic degradation trajectory trackable via periodic reference-cycle testing.

**Line-level synchronization modeling**:

- Statistical process control on aggregate cycle-time and inter-station timing metrics, since line-level degradation is often more actionable at the aggregate-line level (which station is drifting relative to the others) than through isolated single-robot analysis.

**Cross-robot fleet comparison**:

- For lines with multiple identical robot models performing similar tasks, comparative benchmarking (ranking robots by relative feature deviation from fleet median) provides an effective relative health signal without needing an absolute healthy-state baseline for each individual unit.

### Example: Per-Joint Following-Error Trending (Python)

```python
import numpy as np
import pandas as pd

def joint_health_trend(reference_run_logs, joint_id):
    """
    reference_run_logs: list of DataFrames, one per periodic reference-cycle run,
    each with columns ['timestamp', 'cmd_angle', 'actual_angle'] for the given joint.
    """
    results = []
    for run_id, log_df in enumerate(reference_run_logs):
        error = log_df["cmd_angle"] - log_df["actual_angle"]
        rms_error = np.sqrt(np.mean(error**2))
        peak_error = np.max(np.abs(error))
        results.append({
            "run_id": run_id,
            "joint_id": joint_id,
            "rms_following_error": rms_error,
            "peak_following_error": peak_error,
        })

    trend_df = pd.DataFrame(results)
    trend_df["deviation_from_baseline_pct"] = (
        (trend_df["rms_following_error"] - trend_df["rms_following_error"].iloc[0])
        / trend_df["rms_following_error"].iloc[0] * 100
    )
    return trend_df
```

**Output**: A per-run trend table for a single joint's following error, with percentage deviation from the earliest (presumed healthiest) reference run, suitable for control-chart-style trending of harmonic drive wear across the robot's operating life.

### AGV/AMR Fleet Considerations

- **Battery health monitoring**: State-of-health degradation (capacity fade, internal resistance rise) is a dominant PdM concern for mobile robot fleets, tracked via charge/discharge cycle counting and voltage-under-load trending rather than the vibration-centric approaches used for fixed robots.
- **Wheel and drive motor wear**: Differential wheel-speed tracking against commanded velocity reveals drive-train wear or wheel slippage, analogous to servo following-error concepts but applied to mobile-base propulsion.
- **Localization sensor drift**: LIDAR or vision-based localization sensor degradation (dust accumulation, calibration drift) is typically monitored via localization-confidence metrics reported by the AMR's own navigation stack rather than external condition-monitoring hardware.

### Integration with Line Control and MES

- PdM alerts for individual robots are generally most valuable when correlated against line-level context (which product variant, which shift, concurrent alarms from adjacent stations), since a robot's apparent health degradation can sometimes reflect a genuinely harder task mix rather than mechanical wear.
- Scheduling maintenance interventions on synchronized lines requires coordination with overall line takt time and changeover schedules, since a single robot's downtime on a tightly coupled line typically halts the entire line rather than only that station.

### Practical Considerations

- **Reference-trajectory consistency**: Following-error and current-signature trending are only comparable across runs if the reference trajectory, payload, and environmental conditions (notably temperature, since servo behavior is thermally sensitive) are held consistent; uncontrolled variation in any of these can be mistaken for mechanical degradation.
- **Multi-joint interaction effects**: Because a 6-axis robot's joints interact dynamically (gravity compensation, coupled inertial loading), isolating a single joint's degradation from feature data collected during general production motion (rather than a controlled reference trajectory) is considerably harder than the single-axis case in CNC machines.
- **Sparse failure data**: Individual robot joint failures are relatively rare events per unit, making supervised failure classification data-scarce; anomaly detection and degradation-curve approaches are typically more practical than classification models trained on historical failure labels.
- Model performance for harmonic-drive wear and servo-health estimates may vary meaningfully across robot models, payload profiles, and duty cycles; a model validated on one robot application (e.g., palletizing) is not guaranteed to transfer directly to a different application (e.g., high-speed pick-and-place) without re-validation.

**Next Steps:**

- Harmonic Drive and Cycloidal Reducer Wear Mechanisms
- Servo Following-Error Analysis for Multi-Axis Systems
- Battery State-of-Health Estimation for AGV/AMR Fleets
- Line-Level Synchronization and Cycle-Time Drift Analysis
- Robot Controller Data Access via Vendor APIs (Fanuc, ABB, KUKA, Yaskawa)
- Cross-Robot Fleet Benchmarking for Relative Health Ranking