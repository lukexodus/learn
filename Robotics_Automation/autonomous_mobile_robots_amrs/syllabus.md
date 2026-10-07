## Table of Contents: Autonomous Mobile Robots (AMRs)

### Foundations of Mobile Robotics

- History and evolution of autonomous mobile robots
- Robot classification and taxonomy
- Mobile robot applications across industries
- Fundamental coordinate frames and reference systems
- Degrees of freedom and configuration space
- Mobile robot design constraints and tradeoffs

### Kinematics and Locomotion

- Wheeled locomotion architectures
- Differential drive kinematics
- Ackermann steering kinematics
- Omnidirectional and mecanum wheel kinematics
- Synchro-drive and tricycle configurations
- Legged locomotion fundamentals
- Tracked and hybrid locomotion systems
- Forward and inverse kinematic models
- Nonholonomic constraints
- Wheel slippage and traction modeling

### Dynamics and Actuation

- Rigid body dynamics for mobile robots
- Motor types and selection criteria
- DC motor modeling and control
- Gearbox and transmission design
- Motor driver electronics and H-bridges
- Torque, speed, and power tradeoffs
- Battery systems and power budgeting
- Thermal and mechanical load considerations

### Sensors for Perception

- Proprioceptive vs exteroceptive sensing
- Wheel encoders and odometry sensing
- Inertial measurement units
- Ultrasonic and infrared range sensors
- 2D and 3D LiDAR fundamentals
- RGB and RGB-D cameras
- Stereo vision systems
- GPS and GNSS positioning
- Magnetic and inductive line sensors
- Sensor noise characterization
- Sensor fusion principles

### State Estimation

- Odometry-based pose estimation
- Error propagation in dead reckoning
- Kalman filter fundamentals
- Extended Kalman filter for nonlinear systems
- Unscented Kalman filter
- Particle filter methods
- Sensor fusion architectures
- Bias estimation and calibration
- Multi-sensor time synchronization

### Mapping

- Occupancy grid mapping
- Feature-based mapping
- Topological mapping
- Semantic mapping
- 3D mapping and point clouds
- Map representation tradeoffs
- Map merging and multi-robot mapping
- Dynamic environment mapping

### Localization

- Markov localization
- Monte Carlo localization
- Landmark-based localization
- Scan matching techniques
- Global localization and kidnapped robot problem
- Indoor localization technologies
- Outdoor and GNSS-denied localization

### Simultaneous Localization and Mapping

- SLAM problem formulation
- EKF-SLAM
- Graph-based SLAM
- Factor graphs and pose graph optimization
- Particle filter SLAM (FastSLAM)
- Visual SLAM
- LiDAR SLAM
- Visual-inertial SLAM
- Loop closure detection
- Multi-robot collaborative SLAM
- SLAM benchmarking and datasets

### Path Planning

- Configuration space representation
- Graph search algorithms
- Dijkstra and A* planning
- D* and D* Lite for dynamic replanning
- Sampling-based planning
- Rapidly-exploring random trees
- Probabilistic roadmaps
- Potential field methods
- Trajectory optimization
- Multi-goal and coverage path planning
- Hierarchical planning architectures

### Motion Control

- Trajectory tracking control
- PID control for mobile robots
- Model predictive control
- Feedback linearization
- Pure pursuit controllers
- Dynamic window approach
- Timed elastic band local planning
- Velocity and acceleration profile generation
- Smooth path interpolation methods

### Obstacle Avoidance and Safety

- Reactive obstacle avoidance
- Vector field histogram methods
- Social force models for pedestrian environments
- Safety-rated scanners and standards
- Emergency stop systems
- Functional safety architectures
- Risk assessment for AMR deployment

### Multi-Robot Systems

- Fleet management architectures
- Task allocation algorithms
- Traffic management and deadlock avoidance
- Multi-robot coordination protocols
- Swarm robotics principles
- Distributed decision making
- Communication protocols for robot fleets

### Software Architecture

- Robot software design patterns
- Robot Operating System fundamentals
- ROS 2 architecture and DDS middleware
- Node design and message passing
- Behavior trees for robot control
- Finite state machines in robotics
- Real-time operating system considerations
- Simulation environments and digital twins
- Hardware abstraction layers

### Perception and Machine Learning

- Object detection for robotics
- Semantic segmentation
- Deep learning for obstacle classification
- Reinforcement learning for navigation
- Imitation learning approaches
- Sim-to-real transfer techniques
- Anomaly detection in sensor streams

### Human-Robot Interaction

- Interface design for operators
- Robot-to-human communication signals
- Shared workspace safety design
- Voice and gesture interaction
- Teleoperation systems
- Trust and predictability in robot behavior

### Systems Integration

- Hardware-software integration workflows
- Networking and communication infrastructure
- Charging and docking systems
- Fleet dashboards and monitoring
- Integration with warehouse execution systems
- Integration with enterprise resource planning systems
- Edge computing and onboard compute selection

### Testing and Validation

- Unit testing for robotics software
- Hardware-in-the-loop testing
- Simulation-based validation
- Field testing methodologies
- Performance benchmarking metrics
- Regression testing for navigation stacks
- Reliability and mean-time-between-failure analysis

### Standards, Regulation, and Ethics

- Industrial safety standards for AMRs
- Regulatory frameworks by region
- Ethical considerations in autonomous systems
- Data privacy in robot sensing
- Liability frameworks for autonomous operation

### Industry Applications and Case Studies

- Warehouse and logistics AMRs
- Manufacturing and factory floor AMRs
- Last-mile delivery robots
- Agricultural autonomous vehicles
- Healthcare and hospital logistics robots
- Cleaning and facility service robots
- Outdoor and off-road autonomous platforms

### Advanced Topics and Emerging Trends

- Foundation models for robot perception and planning
- Vision-language-action models
- Neuromorphic sensing and computing
- Legged and dynamic mobility research frontiers
- Long-horizon autonomy and lifelong learning
- Robot fleet cybersecurity
