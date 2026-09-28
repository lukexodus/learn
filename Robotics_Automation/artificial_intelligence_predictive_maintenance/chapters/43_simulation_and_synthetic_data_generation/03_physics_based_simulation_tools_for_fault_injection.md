## Physics Based Simulation Tools for Fault Injection


### Overview

Physics-based simulation tools model the mechanical, electrical, thermal, or fluid dynamics of industrial equipment using first-principles engineering models, enabling engineers to inject controlled fault conditions into a virtual representation rather than relying solely on data-driven signal synthesis. It is not always possible to acquire data from physical equipment in the field under typical fault conditions, since permitting faults to occur in the field may lead to catastrophic failure and destroyed equipment, and generating faults intentionally under controlled circumstances can be time-consuming, costly, or unfeasible. A solution to this challenge is to create a digital twin of the equipment and generate sensor data for various fault conditions through simulation, enabling engineers to generate the sensor data needed for a predictive maintenance workflow, including tests with all possible fault combinations and faults of varying severity.

### Role in the Predictive Maintenance Pipeline

```mermaid
flowchart TD
    A[Physical Equipment Design/CAD Data] --> B[Physics-Based Model Construction]
    B --> C[Model Tuning Against Measured Data]
    C --> D[Digital Twin - Validated Baseline Model]
    D --> E{Fault Injection}
    E --> F[Component Degradation Parameters]
    E --> G[Failure Mode Simulation]
    F --> H[Synthetic Sensor Data - Multiple Fault Severities]
    G --> H
    H --> I[Labeled Training Dataset for ML Model]
    I --> J[Predictive Maintenance Algorithm]
```

### Core Tools in This Category

**Key Points**

- **MATLAB, Simulink, and Simscape** (MathWorks) — used to build multidomain physical system models (mechanical, hydraulic, electrical, thermal) and combine them with machine learning workflows for predictive maintenance algorithm design
- **Ansys Twin Builder** — a multidomain systems modeler combining 0D application-specific libraries, 3D physics solvers, and reduced-order model (ROM) capabilities to build, validate, and deploy simulation-based digital twins
- **SAP Predictive Engineering Insights, enabled by Ansys** — combines SAP's Enterprise Asset Management capabilities with Ansys Twin Builder's physics-based simulation capability, translating insights from simulation-based digital twins into maintenance and operational actions
- **Modelica-based tools** — an open modeling language for multidomain physical systems, used within Ansys Twin Builder and other simulation platforms for hierarchical, equation-based system modeling

### MATLAB/Simulink/Simscape Workflow: Triplex Pump Example

A documented reference workflow illustrates the design of a predictive maintenance algorithm for a triplex pump using MATLAB, Simulink, and Simscape: a digital twin of the actual pump is created in Simscape and tuned to match measured data, and machine learning is then used to create the predictive maintenance algorithm from the resulting simulated sensor data.

```mermaid
flowchart LR
    A[Triplex Pump - Physical System] --> B[Simscape Multidomain Model]
    B --> C[Model Tuning Against Measured Sensor Data]
    C --> D[Validated Digital Twin]
    D --> E[Inject Valve/Seal/Bearing Fault Parameters]
    E --> F[Simulated Pressure/Flow/Vibration Signals]
    F --> G[MATLAB/ML Toolbox - Model Training]
```

**Illustrative Simscape-style fault parameterization concept (MATLAB):**

```matlab
% Conceptual illustration of fault injection via parameter modification
% in a Simscape hydraulic pump model

pump_params.leakage_coefficient = baseline_leakage;  % healthy baseline
pump_params.valve_stiffness = baseline_stiffness;

% Inject a progressive valve degradation fault
fault_severity = 0.4;  % 0 = healthy, 1 = fully failed
pump_params.valve_stiffness = baseline_stiffness * (1 - fault_severity);
pump_params.leakage_coefficient = baseline_leakage * (1 + 2 * fault_severity);

simOut = sim('triplex_pump_model', 'StopTime', '100');
pressure_signal = simOut.pressure_sensor.Data;
```

[Unverified] Exact Simscape block parameterization and API syntax vary by MATLAB/Simulink version and the specific physical domain library in use (Simscape Fluids, Simscape Driveline, Simscape Electrical); the current MathWorks documentation for the relevant toolbox should be consulted before implementation.

### Ansys Twin Builder: Hybrid Digital Twin Architecture

Ansys Twin Builder is described as a uniquely open solution that allows engineers to create digital twins — connected, virtual replicas of in-service physical assets — supporting Hybrid Digital Twins that combine physics-based Reduced Order Models (ROMs) derived from detailed 3D simulations (from tools such as Ansys Fluent and Ansys Mechanical) with data-driven analytics such as machine learning, to improve prediction accuracy and asset management.

**Key Points**

- **Multidomain Systems Modeler** — allows engineers to create hierarchical schematics of complex systems using built-in libraries and standard languages including VHDL-AMS, Modelica, C/C++, Python, and SPICE
- **Reduced Order Models (ROMs)** — compile complex 3D physics simulations into compact, high-performing models that run in a fraction of the time required by the full 3D simulation, enabling real-time or near-real-time performance suitable for online fault injection and monitoring scenarios
- **Twin Deployer** — exports the digital twin model as an executable (FMU, C/C++ code) that can be deployed to the cloud, the edge, or offline, and integrates with major Industrial IoT platforms
- Reported outcomes cited by the vendor include cutting the time required to create an accurate product model potentially in half, with maintenance cost savings of up to 20% and a potential 25% increase in product performance over an asset's lifetime; [Unverified] these figures are vendor-reported and actual results depend heavily on the specific application, model fidelity, and implementation quality

```mermaid
flowchart TD
    A[3D Physics Simulation - Ansys Fluent/Mechanical] --> B[Reduced Order Model - ROM Extraction]
    C[Data-Driven Analytics - ML Layer] --> D[Hybrid Digital Twin]
    B --> D
    D --> E[Twin Deployer - FMU/C++ Export]
    E --> F[Cloud/Edge/Offline Deployment]
    E --> G[IIoT Platform Integration]
```

### Fault Injection Methodology in Physics-Based Models

**Key Points**

- **Parametric degradation injection** — modify physical parameters (stiffness, damping coefficient, friction coefficient, leakage rate, resistance) within the validated model to represent progressive component wear, rather than modifying the output signal directly as in signal-injection augmentation approaches
- **Discrete fault-state switching** — represent discontinuous failure events (a valve sticking, a seal rupturing, an electrical short) as a state change in the model's governing equations at a defined simulation time
- **Multi-fault combination testing** — because physics-based models represent the full system, they enable testing combinations of simultaneous faults (e.g., simultaneous bearing wear and misalignment) that would be exceptionally difficult and costly to physically stage on real equipment
- **Severity sweeps** — systematically varying a fault parameter across a defined range (e.g., 0% to 100% valve degradation) generates a labeled dataset spanning the full progression from incipient to advanced fault states, directly useful for training Remaining Useful Life (RUL) regression models

### Model Validation and Tuning

Before a physics-based model can be trusted to generate representative fault data, it must be tuned to match measured data from the real system under known, healthy operating conditions. This validation step is essential: a digital twin's simulated fault signatures are only as trustworthy as the underlying model's fidelity to the real system's baseline dynamics.

**Key Points**

- Compare simulated healthy-state sensor outputs (vibration, pressure, temperature) against real measured baseline data across the expected range of operating conditions (speed, load) before proceeding to fault injection
- Iteratively adjust model parameters (mass, stiffness, damping, friction, fluid properties) to minimize discrepancy between simulated and measured healthy-state signals
- Where available, validate simulated fault signatures against any real (even limited) fault examples or physical seeded-fault test data, as an additional cross-check beyond healthy-state tuning alone

### Comparison: Physics-Based Simulation vs. Data-Driven Generative Methods

| Dimension | Physics-Based Simulation (Simscape, Twin Builder) | Data-Driven Generative Methods (GAN, VAE) |
| --- | --- | --- |
| Interpretability | High — every parameter has physical meaning | Lower — learned latent representations are less directly interpretable |
| Data requirement | Requires engineering/CAD knowledge of the system, less dependent on large labeled datasets | Requires some real examples to learn from; quality depends on training data availability |
| Fault type coverage | Limited to fault mechanisms explicitly modeled in the physics | Can potentially capture complex or poorly-understood fault patterns present in training data |
| Multi-fault combinations | Well-suited, since the full system model can represent simultaneous fault interactions | Requires explicit conditioning or sufficient combined-fault training examples |
| Computational cost | Can be high for full 3D physics; ROM extraction mitigates this for real-time use | Training can be computationally intensive; inference/generation is typically fast |
| Tooling maturity for industrial use | Mature, established commercial tools with long track records (MATLAB, Ansys) | Rapidly evolving; less standardized tooling specifically for industrial sensor time series |

### Enterprise Integration Pattern

The SAP Predictive Engineering Insights solution, enabled by Ansys, illustrates a pattern for combining physics-based simulation directly with enterprise asset management: this solution combines SAP's Enterprise Asset Management capabilities with Ansys's physics-based simulation capability, providing the ability to translate insights from simulation-based digital twins into actions that improve maintenance and operational outcomes, once the digital twin is connected to live operational data and can simulate future states to predict when problems might occur.

### Common Pitfalls

- **Insufficient model validation before fault injection**: injecting faults into an unvalidated or poorly-tuned baseline model produces synthetic data that may not reflect real system dynamics, regardless of how physically plausible the fault mechanism itself is
- **Overreliance on default component libraries without customization**: generic library components (e.g., a standard bearing or valve model) may not capture the specific characteristics of the actual installed equipment; parameter tuning against real measured data is generally necessary
- **Neglecting reduced-order model fidelity trade-offs**: converting a high-fidelity 3D physics simulation into a ROM for real-time performance can introduce approximation errors; the acceptable fidelity loss should be assessed against the specific fault signatures the ROM is intended to capture
- **Treating physics-based simulation as fully replacing physical validation**: even a well-tuned digital twin benefits from cross-checking against any available real fault data or physical seeded-fault testing, since some failure mechanisms involve complexities (material defects, manufacturing variability) not fully captured by idealized physical models
- **Licensing and tooling cost underestimation**: commercial physics-based simulation platforms typically use quote-based, high-end engineering licensing models; project budgets should account for this alongside the specialized engineering expertise required to build accurate multidomain models

### Related Topics

- Digital twin architectures for full-system predictive maintenance simulation
- Simulating sensor data for rare fault events using signal injection and generative methods
- Reduced-order modeling (ROM) techniques for real-time simulation performance
- Model validation and tuning methodologies for physics-based digital twins
- Multidomain systems modeling languages (Modelica, VHDL-AMS)
- Enterprise integration of simulation-based insights into CMMS/EAM systems
- Hybrid modeling approaches combining physics-based and data-driven methods