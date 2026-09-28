## Table of Contents: Control Theory (PID & Beyond) (Robotics & Automation Context)

### Foundations of Systems and Signals

- What is a dynamical system
- Open-loop vs closed-loop control
- Signals, systems, and block diagrams
- Linear vs nonlinear systems
- Time-invariant vs time-varying systems
- Continuous-time vs discrete-time systems
- Superposition and linearity properties
- State variables and state-space thinking

### Mathematical Prerequisites

- Differential equations for dynamic systems
- Linear algebra for control (vectors, matrices, eigenvalues)
- Complex numbers and the complex plane
- Laplace transforms and properties
- Inverse Laplace transforms
- Z-transforms for discrete systems
- Transfer functions from differential equations
- Partial fraction expansion for system response

### Modeling Physical Systems

- Newtonian mechanics for robotic systems
- Mechanical translational systems (mass-spring-damper)
- Mechanical rotational systems and moments of inertia
- Electrical circuit analogies (RLC systems)
- Electromechanical systems (DC motors)
- Deriving equations of motion for robotic manipulators
- Linearization of nonlinear models
- System identification from experimental data

### Time-Domain System Response

- First-order system response and time constants
- Second-order system response
- Damping ratio, natural frequency, and pole location
- Rise time, settling time, overshoot, peak time
- Steady-state error analysis
- Effect of poles and zeros on transient response
- Dominant pole approximation

### Frequency-Domain Analysis

- Frequency response fundamentals
- Bode plots: magnitude and phase
- Nyquist plots and criterion
- Gain margin and phase margin
- Resonance and bandwidth
- Nichols charts

### Stability Analysis

- Definitions of stability (BIBO, Lyapunov)
- Routh-Hurwitz stability criterion
- Root locus method
- Root locus rules and sketching techniques
- Stability margins from frequency response
- Lyapunov stability theory for nonlinear systems
- Lyapunov function construction methods

### PID Control Fundamentals

- Proportional control and its limitations
- Integral control and elimination of steady-state error
- Derivative control and damping improvement
- The complete PID control law
- Effect of each PID term on transient response
- Integral windup and its consequences
- PID variants (P, PI, PD, PID)

### PID Tuning Methods

- Manual tuning heuristics
- Ziegler-Nichols tuning method
- Cohen-Coon tuning method
- Relay feedback auto-tuning
- Frequency-response-based tuning
- Optimization-based tuning (IAE, ISE, ITAE criteria)
- Software and simulation-based tuning workflows

### Practical PID Implementation

- Discrete-time PID implementation
- Anti-windup techniques (clamping, back-calculation)
- Derivative kick and filtering the derivative term
- Setpoint weighting
- Bumpless transfer between manual and automatic modes
- Sampling rate selection and its effects
- Fixed-point vs floating-point implementation on embedded systems
- PID implementation on microcontrollers and RTOS

### Cascade and Multi-Loop Control Architectures

- Cascade control structures
- Inner-loop and outer-loop tuning strategy
- Feedforward control combined with feedback
- Ratio control
- Split-range control
- Selector and override control strategies

### Classical Control Design Techniques

- Lead compensator design
- Lag compensator design
- Lead-lag compensator design
- Loop shaping in frequency domain
- Pole placement via classical methods
- Compensator design using root locus

### State-Space Control

- State-space representation and canonical forms
- Controllability and observability
- Pole placement via state feedback
- Ackermann's formula
- Full-order state observers
- Reduced-order observers
- Separation principle
- Integral action in state-space controllers

### Optimal Control

- Performance indices and cost functionals
- Linear Quadratic Regulator (LQR)
- Weighting matrix selection for LQR
- Linear Quadratic Gaussian (LQG) control
- Kalman filtering for state estimation
- Extended Kalman Filter for nonlinear estimation
- Unscented Kalman Filter
- Pontryagin's minimum principle
- Dynamic programming and Hamilton-Jacobi-Bellman equation

### Robust Control

- Sources of model uncertainty
- Sensitivity and complementary sensitivity functions
- Small gain theorem
- H-infinity control fundamentals
- Mu-synthesis and structured singular value
- Robust stability vs robust performance tradeoffs
- Quantitative Feedback Theory (QFT)

### Nonlinear Control

- Common nonlinearities in robotic actuators
- Phase plane analysis
- Describing function method
- Feedback linearization
- Sliding mode control
- Chattering reduction techniques
- Backstepping control design
- Gain scheduling
- Adaptive control fundamentals
- Model Reference Adaptive Control (MRAC)
- Self-tuning regulators

### Model Predictive Control

- MPC fundamentals and receding horizon concept
- Prediction models for MPC
- Cost function formulation and constraints
- Quadratic programming for linear MPC
- Nonlinear MPC formulation
- Real-time optimization solvers for MPC
- Explicit MPC for embedded applications
- Stability guarantees in MPC

### Digital Control Systems

- Sampling theorem and aliasing
- Zero-order hold and discretization methods
- Discrete transfer functions and difference equations
- Mapping between s-plane and z-plane
- Discrete-time stability analysis
- Digital compensator design
- Effects of quantization and finite word length

### Robotic Manipulator Control

- Kinematics review for control context
- Dynamics of robotic manipulators (Euler-Lagrange formulation)
- Computed torque control
- Independent joint control
- Operational space control
- Impedance control
- Admittance control
- Force and hybrid position-force control
- Compliant control for physical human-robot interaction

### Mobile Robot and Vehicle Control

- Kinematic models for wheeled mobile robots
- Trajectory tracking control for mobile robots
- Path following vs trajectory tracking
- Nonholonomic constraints and controllability
- Differential drive and Ackermann steering control
- Control of underactuated systems
- Balance control for legged and wheeled-inverted-pendulum robots

### Aerial and Underwater Vehicle Control

- Quadrotor dynamics and control architecture
- Attitude control (PID, backstepping, geometric control)
- Position control cascades for UAVs
- Fixed-wing aircraft control basics
- Underwater vehicle dynamics and control challenges
- Disturbance rejection for aerial systems (wind gusts)

### Sensor Integration and State Estimation

- Sensor noise characterization
- Sensor fusion fundamentals
- Complementary filters
- Kalman filter implementation for robotics
- Particle filters for nonlinear/non-Gaussian estimation
- Observer-based control with sensor fusion
- Delay compensation in feedback loops

### Actuators and Control Hardware

- DC motor control fundamentals
- Brushless motor control (FOC, commutation)
- Servo motor control loops
- Hydraulic and pneumatic actuator control
- Motor driver electronics and PWM
- Encoder and resolver feedback processing
- Current, velocity, and position control loop hierarchy

### Multi-Agent and Networked Control

- Consensus algorithms for multi-robot systems
- Formation control strategies
- Distributed control architectures
- Networked control systems and time delay effects
- Event-triggered and self-triggered control
- Swarm robotics control principles

### Learning-Based and Intelligent Control

- Fuzzy logic control fundamentals
- Neural network control approaches
- Reinforcement learning for control
- Iterative learning control
- Data-driven control methods
- Sim-to-real transfer for learned controllers
- Safety-aware learning-based control (control barrier functions)

### Safety, Constraints, and Verification

- Actuator saturation and constraint handling
- Control barrier functions for safety
- Reachability analysis
- Formal verification of control systems
- Fault detection and isolation
- Fault-tolerant control design
- Safety certification standards in robotics

### Simulation, Tools, and Real-World Deployment

- Control system simulation in MATLAB/Simulink
- Python-based control design (control, scipy libraries)
- ROS/ROS2 control frameworks
- Hardware-in-the-loop testing
- Real-time operating systems for control
- Controller deployment on embedded platforms
- Debugging and diagnosing control loop performance
- Data logging and control system analytics

### Case Studies and Capstone Applications

- Designing a PID controller for a robotic arm joint
- Building a self-balancing robot controller
- Tuning a drone flight controller from scratch
- Implementing MPC for an autonomous vehicle
- Full-stack control pipeline: sensing to actuation
