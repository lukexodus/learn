## Table of Contents: Sensors & Measurement (Robotics & Automation Context)

### Foundations of Measurement Science

- The International System of Units and Dimensional Analysis
- Accuracy, Precision, Resolution, and Sensitivity
- Systematic Error, Random Error, and Error Propagation
- Measurement Uncertainty Analysis
- Static Sensor Characteristics: Linearity, Hysteresis, and Dead Band
- Dynamic Sensor Characteristics: Response Time, Bandwidth, and Settling Time
- Measurement Traceability and Reference Standards

### Sensor and Transducer Fundamentals

- Sensor, Transducer, and Actuator Definitions
- Active Versus Passive Sensing Principles
- Analog Versus Digital Sensor Output
- Contact Versus Non-Contact Sensing Modalities
- Proprioceptive, Exteroceptive, and Exproprioceptive Classification
- Sensor Classification by Measurand and Application Domain

### Signal Conditioning Fundamentals

- Operational Amplifiers and Instrumentation Amplifiers
- Wheatstone Bridge Circuits for Resistive Sensors
- Analog Filtering: Low-Pass, High-Pass, Band-Pass, and Notch
- Noise Sources and Coupling Mechanisms
- Grounding, Shielding, and Twisted-Pair Wiring Techniques
- Galvanic Isolation and Signal Level Shifting

### Analog-to-Digital Conversion and Sampling

- ADC Architectures: SAR, Sigma-Delta, and Flash
- Sampling Theory and the Nyquist Criterion
- Quantization Error and Effective Resolution
- Anti-Aliasing Filter Design
- Digital-to-Analog Conversion for Feedback and Control Loops

### Position and Displacement Sensing

- Potentiometric Position Sensors
- Linear and Rotary Variable Differential Transformers
- Incremental Rotary Encoders
- Absolute Rotary Encoders
- Resolvers and Synchro Systems
- Capacitive and Inductive Displacement Sensors
- Magnetostrictive Linear Position Sensors

### Velocity, Acceleration, and Inertial Sensing

- Tachogenerators and Rotational Velocity Sensing
- Piezoelectric Accelerometers
- MEMS Capacitive Accelerometers
- MEMS Vibratory Gyroscopes
- Fiber Optic and Ring Laser Gyroscopes
- Inertial Measurement Unit Architecture
- IMU Bias, Drift, and Scale-Factor Error

### Force, Torque, and Tactile Sensing

- Strain Gauge Principles and Configurations
- Load Cell Design Topologies
- Piezoelectric and Piezoresistive Force Sensors
- Joint Torque Sensing in Robotic Manipulators
- Six-Axis Force and Torque Sensors
- Tactile Sensor Arrays and Robotic Skin
- Soft and Flexible E-Skin Sensing

### Proximity and Short-Range Sensing

- Inductive Proximity Sensors
- Capacitive Proximity Sensors
- Ultrasonic Ranging Sensors
- Infrared Proximity Sensors
- Photoelectric Sensors
- Time-of-Flight Proximity Sensors

### Pressure, Flow, and Fluidic Sensing

- Piezoresistive Pressure Sensors
- Capacitive Pressure Sensors
- Differential Pressure and Flow Measurement
- Pneumatic and Hydraulic Sensing in Robotic Actuation
- Vacuum Sensing for End-Effector Grippers

### Temperature and Thermal Sensing

- Thermocouple Principles and Cold-Junction Compensation
- Resistance Temperature Detectors
- Thermistors and Their Nonlinear Response
- Infrared and Non-Contact Temperature Sensing
- Semiconductor Temperature Sensors
- Thermal Imaging for Robotic Perception

### Vision and Imaging Sensors

- CCD Versus CMOS Sensor Architecture
- Global Shutter Versus Rolling Shutter Tradeoffs
- Stereo Vision Systems
- Structured Light Depth Sensing
- RGB-D Depth Camera Architectures
- Event-Based and Neuromorphic Vision Sensors
- Thermal and Hyperspectral Imaging Sensors

### Laser and Time-of-Flight Ranging

- LiDAR Operating Principles: Pulsed, Phase-Shift, and FMCW
- Mechanical Spinning LiDAR Architectures
- Solid-State and MEMS LiDAR
- Flash LiDAR and Optical Phased Arrays
- Point Cloud Data Representation and Processing
- LiDAR Performance Metrics and Environmental Limitations

### Magnetic, Chemical, and Environmental Sensing

- Hall Effect Sensing Principles
- Magnetometers and Electronic Compass Sensing
- Metal Oxide and Electrochemical Gas Sensors
- Humidity Sensing Techniques
- pH and Liquid Chemical Sensors
- Radiation Sensing for Robotic Applications

### Acoustic Sensing and Robotic Audition

- Microphone Arrays for Robotic Audition
- Beamforming and Sound Source Localization
- Acoustic Emission Sensing for Structural and Fault Monitoring
- Ultrasonic Sensing for Level, Flow, and Non-Destructive Testing

### Sensor Fusion and Estimation Theory

- Rationale for Sensor Fusion: Redundancy and Complementarity
- Bayesian Estimation Fundamentals
- The Kalman Filter
- Extended Kalman Filter
- Unscented Kalman Filter
- Particle Filters
- Complementary Filters
- Factor Graph and Optimization-Based Estimation

### Localization, Odometry, and SLAM

- Wheel Odometry and Dead Reckoning
- Visual Odometry
- Visual-Inertial Odometry
- GNSS Fundamentals for Robotic Localization
- INS and GNSS Integration
- Simultaneous Localization and Mapping
- Loop Closure and Pose Graph Optimization

### Sensor Calibration Techniques

- Intrinsic Camera Calibration
- Extrinsic Multi-Sensor Calibration
- IMU Bias and Scale-Factor Calibration
- LiDAR-Camera Extrinsic Calibration
- Temporal Synchronization Across Sensor Streams
- Calibration Target Design and Procedures

### Sensor Interfacing and Embedded Acquisition

- I2C, SPI, and UART Sensor Interfacing
- CAN Bus for Robotic and Automotive Sensing
- 4 to 20 mA Analog Current-Loop Interfaces
- IO-Link and Smart Sensor Protocols
- Industrial Fieldbus Protocols: Profibus, Profinet, and EtherNet/IP
- Data Acquisition System Architecture
- Real-Time Sampling Constraints in Embedded Systems

### Sensor Middleware and Software Integration

- ROS and ROS2 Sensor Driver Architecture
- Sensor Message Standards and Timestamping
- Sensor Data Logging and Playback
- Multi-Rate Sensor Synchronization
- Sensor Simulation and Noise Modeling
- Sensor Description and Extrinsics in Robot Models

### Machine Learning for Sensor Data

- Learned Perception From Raw Sensor Streams
- Convolutional Networks for Image Sensor Data
- Deep Learning on Point Cloud Data
- Learned Versus Classical Sensor Fusion Architectures
- Anomaly and Fault Detection With Machine Learning
- Simulation-to-Real Transfer for Sensor Models

### Sensor System Design and Selection

- Sensor Selection Criteria: Range, Resolution, and Bandwidth
- Environmental Robustness and IP Rating Considerations
- EMI and EMC Considerations in Sensor Placement
- Redundancy and Fault-Tolerant Sensor Architectures
- Cost, Power, and Integration Tradeoffs
- Sensor Mounting and Mechanical Integration

### Fault Detection, Diagnostics, and Reliability

- Sensor Fault Modes: Bias, Drift, Noise, and Dropout
- Fault Detection and Isolation Methods
- Sensor Health Monitoring and Self-Diagnostics
- Voting and Redundancy Schemes
- Graceful Degradation Strategies for Sensor Failure

### Standards, Safety, and Certification

- Functional Safety Standards: IEC 61508 and ISO 13849
- Safety-Rated Sensors for Industrial Robotics
- Safety Light Curtains and Area Scanners
- Sensor Certification and Metrological Traceability

### Emerging and Advanced Sensing Technologies

- Neuromorphic and Spiking Sensor Architectures
- Quantum Sensing Principles
- Bio-Inspired and Biomimetic Sensors
- Wireless and Energy-Harvesting Sensor Networks
- Multi-Modal Fusion Architectures for Autonomous Systems

### Applied Sensing and Perception Projects

- IMU-Based Orientation Estimation
- Wheel Encoder Odometry Pipeline
- LiDAR-Based Obstacle Detection and Avoidance
- Vision-Based Object Detection and Tracking
- Multi-Sensor Fusion for Mobile Robot Localization
- End-to-End Perception Stack Integration
