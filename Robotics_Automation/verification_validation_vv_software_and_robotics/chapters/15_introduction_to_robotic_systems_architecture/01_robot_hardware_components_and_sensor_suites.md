## Robot Hardware Components and Sensor Suites


### Overview

Robot hardware architecture comprises the physical subsystems that sense, actuate, compute, and power a robotic system. From a Verification & Validation (V&V) standpoint, each hardware category introduces distinct failure modes, calibration requirements, and testability constraints that must be understood before any V&V strategy (unit-level bench testing, hardware-in-the-loop simulation, or field acceptance testing) can be designed.

### Core Hardware Subsystems

**Actuation**

- **Motors**: DC brushed, brushless DC (BLDC), stepper, and servo motors. Selection depends on torque-speed curves, precision requirements, and control complexity.
- **Actuators**: Linear actuators, pneumatic/hydraulic cylinders, and series elastic actuators (SEAs) for compliant force control.
- **Transmission**: Gearboxes, harmonic drives, and belt/pulley systems, each introducing backlash, compliance, or friction non-linearities that affect control accuracy and must be characterized during V&V.

**Compute**

- **Embedded microcontrollers** (e.g., STM32, ESP32) for low-level, deterministic control loops (motor commutation, PID execution).
- **Single-board computers** (e.g., NVIDIA Jetson, Raspberry Pi) for perception, planning, and higher-level autonomy.
- **Real-time operating systems (RTOS)** vs. general-purpose OS: the choice affects determinism guarantees, which is a critical V&V consideration for safety-rated control loops.

**Power**

- Battery chemistries (LiPo, Li-ion, NiMH) with distinct discharge curves, thermal risk profiles, and charge-cycle degradation.
- Power distribution boards (PDBs), voltage regulation (buck/boost converters), and brownout protection circuits.
- [Inference] Power subsystem faults (voltage sag under load) are a common root cause of intermittent sensor or compute failures that are difficult to reproduce in bench testing, since load conditions differ from the field.

### Sensor Suites

Sensors are typically categorized as **proprioceptive** (internal state) or **exteroceptive** (external environment).

**Proprioceptive Sensors**

- **Encoders** (incremental/absolute, optical/magnetic): measure joint or wheel position/velocity. Resolution and quantization error directly bound achievable control precision.
- **Inertial Measurement Units (IMUs)**: accelerometers and gyroscopes, often fused for orientation estimation. Subject to drift (gyro bias) and noise, requiring filtering (e.g., complementary or Kalman filters).
- **Current/torque sensors**: used for force estimation and collision/contact detection.

**Exteroceptive Sensors**

- **LiDAR**: time-of-flight or phase-shift laser ranging, producing point clouds for mapping and obstacle detection. Key V&V concerns: point density, range accuracy, and performance degradation in rain, dust, or reflective surfaces.
- **Cameras**: monocular, stereo, and RGB-D (structured light or time-of-flight). Stereo and RGB-D provide depth but are sensitive to lighting conditions and calibration drift.
- **Ultrasonic sensors**: low-cost proximity sensing, prone to specular reflection errors on angled or soft surfaces.
- **GPS/GNSS**: absolute positioning outdoors; accuracy degrades indoors or in urban canyons (multipath effects).
- **Force/Torque (F/T) sensors**: mounted at end-effectors for manipulation tasks requiring contact force regulation.

### Sensor Fusion Consideration

Most modern robotic systems do not rely on a single sensor modality. Sensor fusion — commonly implemented via Extended Kalman Filters (EKF), Unscented Kalman Filters (UKF), or factor-graph-based approaches — combines proprioceptive and exteroceptive data to produce a more robust state estimate than any single sensor alone.

$$\hat{x}_k = \hat{x}_k^- + K_k(z_k - H\hat{x}_k^-)$$

Here, $\hat{x}_k^-$ is the predicted state, $z_k$ is the sensor measurement, $H$ is the observation model, and $K_k$ is the Kalman gain balancing prediction confidence against measurement confidence.

### V&V Implications by Component

| Component | Primary Failure Modes | Typical V&V Approach |
| --- | --- | --- |
| Motors/Actuators | Overheating, stall, backlash drift | Bench dynamometer testing, thermal cycling |
| Encoders | Signal noise, index misalignment | Static calibration against reference standard |
| IMU | Bias drift, saturation under high dynamics | Allan variance analysis, temperature chamber testing |
| LiDAR | Range dropout, reflectivity artifacts | Controlled-environment scans against known geometry |
| Cameras | Calibration drift, exposure failure under lighting extremes | Checkerboard/ChArUco recalibration routines |
| Power | Voltage sag, cell imbalance | Load-bank testing, coulomb counting validation |

[Unverified] Specific failure rates and mean-time-between-failure (MTBF) figures vary significantly by manufacturer, duty cycle, and environmental exposure, and should be sourced from datasheets or field data for the specific hardware under test rather than assumed generically.

### Architecture Diagram

```mermaid
flowchart TD
    subgraph Power["Power Subsystem"]
        BAT[Battery] --> PDB[Power Distribution Board]
    end
    subgraph Sensing["Sensor Suite"]
        ENC[Encoders]
        IMU[IMU]
        LIDAR[LiDAR]
        CAM[Cameras]
        FT[Force/Torque Sensors]
    end
    subgraph Compute["Compute Layer"]
        MCU[Microcontroller - Real-time Control]
        SBC[Single-Board Computer - Perception/Planning]
    end
    subgraph Actuation["Actuation"]
        MOT[Motors]
        GEAR[Gearbox/Transmission]
    end

    PDB --> MCU
    PDB --> SBC
    PDB --> MOT
    ENC --> MCU
    IMU --> SBC
    LIDAR --> SBC
    CAM --> SBC
    FT --> MCU
    SBC --> MCU
    MCU --> MOT
    MOT --> GEAR
```

### Simplified Sensor Placement Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 300">
<text x="150" y="20" font-size="14" font-weight="bold">Mobile Robot Sensor Placement (svg_diagram)</text>
<rect x="180" y="100" width="140" height="80" fill="none" stroke="black" stroke-width="2" />
<text x="215" y="145" font-size="12">Robot Chassis</text>
<circle cx="180" cy="100" r="8" fill="none" stroke="black" />
<text x="130" y="95" font-size="10">LiDAR</text>
<rect x="240" y="80" width="20" height="12" fill="none" stroke="black" />
<text x="235" y="70" font-size="10">Camera</text>
<rect x="185" y="185" width="15" height="10" fill="none" stroke="black" />
<text x="150" y="205" font-size="10">Ultrasonic</text>
<rect x="300" y="185" width="15" height="10" fill="none" stroke="black" />
<text x="290" y="205" font-size="10">Ultrasonic</text>
<circle cx="200" cy="182" r="10" fill="none" stroke="black" />
<text x="170" y="230" font-size="10">Wheel + Encoder</text>
<circle cx="300" cy="182" r="10" fill="none" stroke="black" />
<text x="280" y="230" font-size="10">Wheel + Encoder</text>
<rect x="230" y="120" width="20" height="15" fill="none" stroke="black" />
<text x="215" y="115" font-size="10">IMU</text>
</svg>

**Next Steps**

- Actuator Selection and Motor Control Fundamentals
- Sensor Calibration Techniques (Intrinsic and Extrinsic)
- Sensor Fusion Algorithms (Kalman/Particle Filters)
- Real-Time Operating Systems for Robotic Control
- Hardware-in-the-Loop (HIL) Testing for Robotic Platforms
- Fault Injection Testing for Sensor Failure Modes